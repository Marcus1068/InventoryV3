//
//  ReminderSettingsSection.swift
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

import SwiftData
import SwiftUI
import UserNotifications

/// Turns warranty and return reminders on and off, in Settings.
struct ReminderSettingsSection: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.openURL) private var openURL

    @AppStorage(ReminderSettings.warrantyEnabledKey) private var warrantyEnabled = false
    @AppStorage(ReminderSettings.warrantyLeadDaysKey) private var warrantyLeadDays = ReminderSettings.defaultLeadDays
    @AppStorage(ReminderSettings.returnEnabledKey) private var returnEnabled = false

    /// Whether notifications were turned off for the app in the system settings.
    @State private var isDenied = false

    var body: some View {
        Section {
            Toggle("Warranty Reminders", isOn: $warrantyEnabled)
            if warrantyEnabled {
                Picker("Remind Me", selection: $warrantyLeadDays) {
                    ForEach(ReminderSettings.leadDayChoices, id: \.self) { days in
                        Text("^[\(days) day](inflect: true) before").tag(days)
                    }
                }
            }
            Toggle("Return Reminders", isOn: $returnEnabled)
            if isDenied && (warrantyEnabled || returnEnabled) {
                Button("Allow Notifications in Settings", systemImage: "bell.slash") {
                    if let url = URL(string: UIApplication.openNotificationSettingsURLString) {
                        openURL(url)
                    }
                }
                .foregroundStyle(.orange)
            }
        } header: {
            Text("Reminders")
        } footer: {
            Text("""
                A notification at 9 in the morning before a warranty ends, and on the day a lent item \
                should come back.
                """)
        }
        .task {
            await updateAuthorization()
        }
        .onChange(of: warrantyEnabled) { _, isOn in remindersChanged(turnedOn: isOn) }
        .onChange(of: returnEnabled) { _, isOn in remindersChanged(turnedOn: isOn) }
        .onChange(of: warrantyLeadDays) { remindersChanged(turnedOn: false) }
    }

    /// Asks for permission when a reminder is turned on, then schedules the reminders again.
    private func remindersChanged(turnedOn: Bool) {
        let container = modelContext.container
        Task {
            if turnedOn {
                _ = await ReminderScheduler.shared.requestAuthorization()
                await updateAuthorization()
            }
            await ReminderScheduler.shared.reschedule(container: container)
        }
    }

    private func updateAuthorization() async {
        isDenied = await UNUserNotificationCenter.current().notificationSettings().authorizationStatus == .denied
    }
}
