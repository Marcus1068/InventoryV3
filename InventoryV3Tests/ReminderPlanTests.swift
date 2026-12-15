//
//  ReminderPlanTests.swift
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
import Testing
@testable import InventoryV3

@Suite("Reminder plan")
struct ReminderPlanTests {
    let store: TestModelStore
    let calendar: Calendar
    let now: Date

    init() throws {
        store = try TestModelStore()
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = .gmt
        self.calendar = calendar
        now = try Date("2026-12-15T12:00:00Z", strategy: .iso8601)
    }

    private func reminders(_ settings: ReminderSettings) throws -> [PlannedReminder] {
        ReminderPlan.reminders(for: try store.items(), settings: settings, now: now, calendar: calendar)
    }

    @Test("A warranty reminder appears the lead time before the warranty ends, at 9 in the morning")
    func warrantyReminder() throws {
        let item = store.item("TV")
        item.purchaseDate = try Date("2025-06-01T00:00:00Z", strategy: .iso8601)
        item.warrantyMonths = 24

        let planned = try reminders(ReminderSettings(warrantyEnabled: true, warrantyLeadDays: 30))
        let reminder = try #require(planned.first)
        #expect(planned.count == 1)
        #expect(reminder.kind == .warranty)
        #expect(reminder.date == (try Date("2027-05-02T09:00:00Z", strategy: .iso8601)))
        #expect(reminder.identifier == "reminder.warranty.\(item.id.uuidString)")
    }

    @Test("No reminder when its day has passed, when it is turned off, or when the item is gone")
    func noReminder() throws {
        let soon = store.item("Lamp")
        soon.purchaseDate = try Date("2025-01-01T00:00:00Z", strategy: .iso8601)
        soon.warrantyMonths = 24 // Ends 1 Jan 2027: 30 days before is already past.
        let gone = store.item("Bike")
        gone.purchaseDate = try Date("2026-06-01T00:00:00Z", strategy: .iso8601)
        gone.warrantyMonths = 24
        gone.disposal = .sold

        #expect(try reminders(ReminderSettings(warrantyEnabled: true, warrantyLeadDays: 30)).isEmpty)
        #expect(try reminders(ReminderSettings(warrantyEnabled: true, warrantyLeadDays: 7)).count == 1)
        #expect(try reminders(ReminderSettings()).isEmpty)
    }

    @Test("A return reminder appears on the return day of a lent item")
    func returnReminder() throws {
        let item = store.item("Drill")
        item.lentTo = "Tom"
        item.returnDate = try Date("2026-12-24T00:00:00Z", strategy: .iso8601)
        let late = store.item("Ladder")
        late.lentTo = "Anna"
        late.returnDate = try Date("2026-12-01T00:00:00Z", strategy: .iso8601)

        let planned = try reminders(ReminderSettings(returnEnabled: true))
        let reminder = try #require(planned.first)
        #expect(planned.count == 1)
        #expect(reminder.kind == .itemReturn)
        #expect(reminder.itemID == item.id)
        #expect(reminder.date == (try Date("2026-12-24T09:00:00Z", strategy: .iso8601)))
    }

    @Test("Only the soonest reminders are kept, within the system limit")
    func limit() throws {
        for index in 0..<(ReminderPlan.maximumCount + 5) {
            let item = store.item("Item \(index)")
            item.lentTo = "Tom"
            item.returnDate = calendar.date(byAdding: .day, value: index + 1, to: now)
        }
        let planned = try reminders(ReminderSettings(returnEnabled: true))
        #expect(planned.count == ReminderPlan.maximumCount)
        #expect(planned.map(\.date) == planned.map(\.date).sorted())
    }
}
