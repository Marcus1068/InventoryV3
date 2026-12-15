//
//  AppLock.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 16.12.26.
//
// Copyright 2026 Marcus Deuß
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

import Foundation
import LocalAuthentication

/// Keeps the inventory behind Face ID, Touch ID or the device passcode. Locks at launch and
/// after the chosen time in the background; one instance serves every window.
@Observable
final class AppLock {
    /// Whether the content is hidden until the user unlocks.
    private(set) var isLocked: Bool
    /// Whether the content is covered because the app is not in front, so the app switcher
    /// does not show it.
    private(set) var isCovered = false
    private(set) var isAuthenticating = false

    private var backgroundDate: Date?
    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        let timeout = AppLockTimeout(rawValue: defaults.string(forKey: AppLockTimeout.storageKey) ?? "") ?? .off
        isLocked = timeout != .off
    }

    var timeout: AppLockTimeout {
        AppLockTimeout(rawValue: defaults.string(forKey: AppLockTimeout.storageKey) ?? "") ?? .off
    }

    /// The app left the foreground.
    func didEnterBackground(at date: Date = .now) {
        guard timeout != .off else { return }
        backgroundDate = date
        isCovered = true
    }

    /// The app is in front again; locks if it was away long enough.
    func didBecomeActive(at date: Date = .now) {
        if timeout.requiresUnlock(backgroundDate: backgroundDate, now: date) {
            isLocked = true
        }
        backgroundDate = nil
        isCovered = false
    }

    /// Turning the lock off unlocks at once.
    func timeoutChanged() {
        if timeout == .off {
            isLocked = false
            isCovered = false
        }
    }

    /// Asks for Face ID, Touch ID or the passcode; unlocks on success.
    func unlock() async {
        guard isLocked, !isAuthenticating else { return }
        isAuthenticating = true
        defer { isAuthenticating = false }
        if await Self.authenticate(reason: String(localized: "Unlock your inventory.")) {
            isLocked = false
        }
    }

    /// Whether this device can ask for Face ID, Touch ID or a passcode at all.
    static var canAuthenticate: Bool {
        LAContext().canEvaluatePolicy(.deviceOwnerAuthentication, error: nil)
    }

    /// "Face ID", "Touch ID", "Optic ID" or "Passcode", for labels.
    static var methodName: LocalizedStringResource {
        let context = LAContext()
        _ = context.canEvaluatePolicy(.deviceOwnerAuthentication, error: nil)
        return switch context.biometryType {
        case .faceID: "Face ID"
        case .touchID: "Touch ID"
        case .opticID: "Optic ID"
        default: "Passcode"
        }
    }

    /// The symbol that goes with `methodName`.
    static var methodSymbol: String {
        let context = LAContext()
        _ = context.canEvaluatePolicy(.deviceOwnerAuthentication, error: nil)
        return switch context.biometryType {
        case .faceID: "faceid"
        case .touchID: "touchid"
        case .opticID: "opticid"
        default: "lock"
        }
    }

    /// Asks the user to authenticate, with the passcode as fallback.
    static func authenticate(reason: String) async -> Bool {
        (try? await LAContext().evaluatePolicy(.deviceOwnerAuthentication, localizedReason: reason)) ?? false
    }
}
