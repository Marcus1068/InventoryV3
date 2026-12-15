//
//  ReminderResponder.swift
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
import Observation
import UserNotifications

/// Opens the item of a reminder the user taps, and shows reminders while the app is in front.
@Observable
final class ReminderResponder: NSObject, UNUserNotificationCenterDelegate {
    static let shared = ReminderResponder()

    /// The key of the item's identifier in a reminder's user info.
    nonisolated static let itemIDKey = "itemID"

    /// The item of the reminder the user tapped, until a window opens it.
    private(set) var pendingItemID: InventoryItem.ID?

    /// Hands over the tapped reminder's item, once.
    func takePendingItemID() -> InventoryItem.ID? {
        defer { pendingItemID = nil }
        return pendingItemID
    }

    nonisolated func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        didReceive response: UNNotificationResponse
    ) async {
        let identifier = response.notification.request.content.userInfo[Self.itemIDKey] as? String
        guard let itemID = identifier.flatMap(UUID.init(uuidString:)) else { return }
        await MainActor.run {
            pendingItemID = itemID
        }
    }

    nonisolated func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification
    ) async -> UNNotificationPresentationOptions {
        [.banner, .sound]
    }
}
