//
//  ReminderPlan.swift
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

/// Works out which warranty and return reminders to schedule. Pure logic, so it can be tested.
enum ReminderPlan {
    /// iOS keeps at most 64 pending notifications per app; the soonest ones are kept.
    static let maximumCount = 60
    /// The hour of the day reminders appear at.
    static let hour = 9

    /// The reminders for `items` that are still ahead of `now`, the soonest first.
    ///
    /// - A warranty reminder appears `warrantyLeadDays` before the warranty ends. When that day
    ///   has already passed, there is none: turning reminders on does not flood the user.
    /// - A return reminder appears on the agreed return day of a lent item.
    /// - Items that are gone get no reminders.
    static func reminders(
        for items: [InventoryItem],
        settings: ReminderSettings,
        now: Date = .now,
        calendar: Calendar = .current
    ) -> [PlannedReminder] {
        var reminders: [PlannedReminder] = []
        for item in items where item.isInStock {
            let name = item.name.isEmpty ? String(localized: "Unnamed") : item.name
            if settings.warrantyEnabled, let end = item.warrantyEnd,
               let day = calendar.date(byAdding: .day, value: -settings.warrantyLeadDays, to: end),
               let date = morning(of: day, calendar: calendar), date > now {
                let endText = end.formatted(date: .long, time: .omitted)
                reminders.append(PlannedReminder(
                    kind: .warranty,
                    itemID: item.id,
                    title: String(localized: "Warranty Ending"),
                    body: String(localized: "The warranty for \(name) ends on \(endText)."),
                    date: date
                ))
            }
            if settings.returnEnabled, item.isLent, let returnDate = item.returnDate,
               let date = morning(of: returnDate, calendar: calendar), date > now {
                reminders.append(PlannedReminder(
                    kind: .itemReturn,
                    itemID: item.id,
                    title: String(localized: "Return Due"),
                    body: String(localized: "\(item.lentTo) should bring back \(name) today."),
                    date: date
                ))
            }
        }
        return Array(reminders.sorted { $0.date < $1.date }.prefix(maximumCount))
    }

    private static func morning(of day: Date, calendar: Calendar) -> Date? {
        calendar.date(bySettingHour: hour, minute: 0, second: 0, of: day)
    }
}
