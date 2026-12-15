//
//  AppLockSettingsSection.swift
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

import SwiftUI

/// The app lock in Settings. Choosing a lock asks to authenticate first, so nobody locks the
/// app without being able to open it.
struct AppLockSettingsSection: View {
    @Environment(AppLock.self) private var lock
    @AppStorage(AppLockTimeout.storageKey) private var timeout = AppLockTimeout.off

    var body: some View {
        Section {
            Picker(selection: Binding(get: { timeout }, set: { choose($0) })) {
                ForEach(AppLockTimeout.allCases) { option in
                    Text(option.title).tag(option)
                }
            } label: {
                Label {
                    Text("Require \(Text(AppLock.methodName))")
                } icon: {
                    Image(systemName: AppLock.methodSymbol)
                }
            }
            .disabled(!AppLock.canAuthenticate)
        } header: {
            Text("Privacy")
        } footer: {
            if AppLock.canAuthenticate {
                Text("""
                    Hides your inventory until you unlock it, when the app starts and after it was in \
                    the background.
                    """)
            } else {
                Text("Set up a passcode on this device to lock the app.")
            }
        }
    }

    private func choose(_ newValue: AppLockTimeout) {
        guard newValue != timeout else { return }
        Task {
            // Turning it on or changing it needs the owner; turning it off too, or anyone could.
            guard await AppLock.authenticate(reason: String(localized: "Change the app lock.")) else { return }
            timeout = newValue
            lock.timeoutChanged()
        }
    }
}
