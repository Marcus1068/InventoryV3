//
//  SiriSettingsSection.swift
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

import AppIntents
import SwiftUI

/// Shows what to say to Siri and links to the app's shortcuts in the Shortcuts app.
struct SiriSettingsSection: View {
    var body: some View {
        Section {
            #if !targetEnvironment(macCatalyst)
            SiriTipView(intent: InventoryValueIntent())
            #endif
            ShortcutsLink()
                .shortcutsLinkStyle(.automaticOutline)
                .frame(maxWidth: .infinity)
                .listRowBackground(Color.clear)
        } header: {
            Text("Siri & Shortcuts")
        } footer: {
            Text("Ask Siri what is in a room, which warranties end soon or what you lent, without opening the app.")
        }
    }
}
