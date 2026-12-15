//
//  SettingsCommand.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 15.12.26.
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

/// "Settings…" (Command-comma): a settings window on the Mac, the Settings page in the
/// sidebar on iPad.
struct SettingsCommand: View {
    let commands: WindowCommandCenter?

    @Environment(\.openWindow) private var openWindow

    var body: some View {
        #if targetEnvironment(macCatalyst)
        Button("Settings…") {
            openWindow(value: AuxiliaryWindow.settings)
        }
        .keyboardShortcut(",")
        #else
        Button("Settings…") {
            commands?.send(.showSettings)
        }
        .keyboardShortcut(",")
        .disabled(!(commands?.canNavigate ?? false))
        #endif
    }
}
