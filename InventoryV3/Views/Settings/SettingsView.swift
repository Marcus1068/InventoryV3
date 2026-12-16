//
//  SettingsView.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 14.12.26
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

import SwiftData
import SwiftUI

/// The Settings tab: appearance and theme, the report profile, data tools, and the About page.
struct SettingsView: View {
    @Environment(ThemeManager.self) private var themeManager

    @AppStorage("ownerName") private var ownerName: String = ""
    @AppStorage("ownerAddress") private var ownerAddress: String = ""
    @AppStorage(InsuranceCoverage.insuredSumKey) private var insuredSum = 0.0

    var body: some View {
        @Bindable var themeManager = themeManager
        NavigationStack {
            List {
                Section {
                    Picker("Appearance", selection: $themeManager.appearance) {
                        ForEach(AppAppearance.allCases) { appearance in
                            Text(appearance.name).tag(appearance)
                        }
                    }
                    .pickerStyle(.segmented)
                    .listRowBackground(Color.clear)
                    .listRowInsets(EdgeInsets())
                } header: {
                    Text("Appearance")
                }

                Section {
                    ThemePicker(manager: themeManager)
                } header: {
                    Text("Theme")
                } footer: {
                    Text("Each theme has a light and a dark variant. The choice applies to this device only.")
                }

                Section {
                    TextField("Name", text: $ownerName)
                    TextField("Address", text: $ownerAddress, axis: .vertical)
                        .lineLimit(2...5)
                    LabeledContent("Sum Insured") {
                        TextField(
                            "Sum Insured",
                            value: $insuredSum,
                            format: .currency(code: InventoryItemPresentation.currencyCode)
                        )
                        .multilineTextAlignment(.trailing)
                        .keyboardType(.decimalPad)
                    }
                } header: {
                    Text("Profile")
                } footer: {
                    Text("""
                        Your name and address appear at the top of generated PDF reports. The sum insured \
                        by your household contents insurance is compared with the value of your items in \
                        Statistics.
                        """)
                }

                ReminderSettingsSection()

                AppLockSettingsSection()

                StorageSection()

                SiriSettingsSection()

                DataManagementSection()

                Section {
                    NavigationLink {
                        AboutView()
                    } label: {
                        Label("About", systemImage: "info.circle")
                    }
                }
            }
            .navigationTitle("Settings")
            .themedBackground()
        }
    }
}

#Preview {
    SettingsView()
        .themed(by: ThemeManager(defaults: UserDefaults(suiteName: "preview") ?? .standard))
        .modelContainer(.previewWithSampleData)
}
