//
//  AppLockTimeout.swift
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

/// How long the app may stay in the background before it asks for Face ID again.
/// Stored by raw value, so the cases must not be renamed.
nonisolated enum AppLockTimeout: String, CaseIterable, Identifiable, Sendable {
    case off
    case immediately
    case oneMinute
    case fifteenMinutes

    static let storageKey = "appLockTimeout"

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .off: "Off"
        case .immediately: "Immediately"
        case .oneMinute: "After 1 Minute"
        case .fifteenMinutes: "After 15 Minutes"
        }
    }

    /// The time in the background after which the app locks; `nil` when it never locks.
    var interval: TimeInterval? {
        switch self {
        case .off: nil
        case .immediately: 0
        case .oneMinute: 60
        case .fifteenMinutes: 15 * 60
        }
    }

    /// Whether an app that went to the background at `backgroundDate` must lock at `now`.
    func requiresUnlock(backgroundDate: Date?, now: Date) -> Bool {
        guard let interval, let backgroundDate else { return false }
        return now.timeIntervalSince(backgroundDate) >= interval
    }
}
