//
//  ReminderScheduler.swift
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

import Foundation
import SwiftData
import UserNotifications

/// Keeps the app's local notifications in step with the inventory and the reminder settings.
final class ReminderScheduler {
    static let shared = ReminderScheduler()

    private var isRunning = false

    /// Schedules the reminders now, then again shortly after each save, for as long as the
    /// calling task runs. Only the first caller of a launch does the work.
    func keepScheduled(container: ModelContainer) async {
        guard !isRunning else { return }
        isRunning = true
        defer { isRunning = false }

        await reschedule(container: container)
        for await _ in NotificationCenter.default.notifications(named: ModelContext.didSave) {
            // Edits often come in bursts; schedule once they settle.
            try? await Task.sleep(for: .seconds(2))
            await reschedule(container: container)
        }
    }

    /// Replaces the app's pending reminders with the ones the inventory needs now.
    func reschedule(container: ModelContainer) async {
        let center = UNUserNotificationCenter.current()
        let pending = await center.pendingNotificationRequests()
            .map(\.identifier)
            .filter { $0.hasPrefix(PlannedReminder.identifierPrefix) }
        center.removePendingNotificationRequests(withIdentifiers: pending)

        let settings = ReminderSettings(defaults: .standard)
        guard settings.isAnyEnabled else { return }
        let status = await center.notificationSettings().authorizationStatus
        guard status == .authorized || status == .provisional else { return }

        let items = (try? container.mainContext.fetch(FetchDescriptor<InventoryItem>())) ?? []
        for reminder in ReminderPlan.reminders(for: items, settings: settings) {
            try? await center.add(Self.request(for: reminder))
        }
    }

    /// Asks for permission to show notifications; `true` when they may be shown.
    func requestAuthorization() async -> Bool {
        (try? await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound])) ?? false
    }

    private static func request(for reminder: PlannedReminder) -> UNNotificationRequest {
        let content = UNMutableNotificationContent()
        content.title = reminder.title
        content.body = reminder.body
        content.sound = .default
        content.userInfo = [ReminderResponder.itemIDKey: reminder.itemID.uuidString]
        let components = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute], from: reminder.date)
        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)
        return UNNotificationRequest(identifier: reminder.identifier, content: content, trigger: trigger)
    }
}
