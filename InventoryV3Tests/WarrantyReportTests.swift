//
//  WarrantyReportTests.swift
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

@Suite("Warranty report")
struct WarrantyReportTests {
    let store: TestModelStore
    let now: Date

    init() throws {
        store = try TestModelStore()
        now = try Date("2026-12-15T12:00:00Z", strategy: .iso8601)
    }

    /// An item bought `monthsAgo` months before `now` with a warranty of `months`.
    @discardableResult
    private func item(_ name: String, boughtMonthsAgo monthsAgo: Int, warranty months: Int) -> InventoryItem {
        let item = store.item(name)
        item.purchaseDate = Calendar.current.date(byAdding: .month, value: -monthsAgo, to: now)
        item.warrantyMonths = months
        return item
    }

    @Test("Items are split into ending soon, still covered and ended")
    func split() throws {
        item("Soon", boughtMonthsAgo: 22, warranty: 24)
        item("Later", boughtMonthsAgo: 1, warranty: 24)
        item("Over", boughtMonthsAgo: 30, warranty: 24)
        item("Long over", boughtMonthsAgo: 40, warranty: 12)
        item("None", boughtMonthsAgo: 1, warranty: 0)

        let report = WarrantyReport(items: try store.items(), horizon: .sixMonths, now: now)
        #expect(report.endingSoon.map(\.name) == ["Soon"])
        #expect(report.running.map(\.name) == ["Later"])
        #expect(report.ended.map(\.name) == ["Over", "Long over"])
        #expect(report.items.count == 4)
    }

    @Test("A longer horizon moves items from still covered to ending soon")
    func horizon() throws {
        item("Ten months left", boughtMonthsAgo: 14, warranty: 24)
        #expect(WarrantyReport(items: try store.items(), horizon: .sixMonths, now: now).endingSoon.isEmpty)
        #expect(WarrantyReport(items: try store.items(), horizon: .twelveMonths, now: now).endingSoon.count == 1)
    }

    @Test("The note says until when, or since when the warranty has ended")
    func endNote() {
        let running = item("Running", boughtMonthsAgo: 1, warranty: 12)
        let ended = item("Ended", boughtMonthsAgo: 13, warranty: 12)
        let none = item("None", boughtMonthsAgo: 1, warranty: 0)
        #expect(WarrantyReport.endNote(for: running, now: now)?.isEmpty == false)
        #expect(WarrantyReport.endNote(for: running, now: now) != WarrantyReport.endNote(for: ended, now: now))
        #expect(WarrantyReport.endNote(for: none, now: now) == nil)
    }
}
