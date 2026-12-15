//
//  InventoryStatisticsTests.swift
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

@Suite("Inventory statistics")
struct InventoryStatisticsTests {
    let store: TestModelStore

    init() throws {
        store = try TestModelStore()
    }

    @Test("Totals, average and most valuable items")
    func totals() throws {
        store.item("TV", price: 900)
        store.item("Lamp", price: 100)
        store.item("Gift")

        let statistics = InventoryStatistics(items: try store.items(), topCount: 1)
        #expect(statistics.itemCount == 3)
        #expect(statistics.totalValue == 1000)
        #expect(statistics.averagePrice == 500)
        #expect(statistics.mostValuable.map(\.name) == ["TV"])
    }

    @Test("Purchases are counted per year of purchase, else the year added")
    func perYear() throws {
        let old = store.item("Old", price: 10)
        old.purchaseDate = try Date("2023-05-01T12:00:00Z", strategy: .iso8601)
        let older = store.item("Older", price: 20)
        older.purchaseDate = try Date("2023-08-01T12:00:00Z", strategy: .iso8601)
        let added = store.item("Added", price: 5)
        added.dateAdded = try Date("2025-02-01T12:00:00Z", strategy: .iso8601)

        let years = InventoryStatistics(items: try store.items()).purchasesPerYear
        #expect(years.map(\.year) == [2023, 2025])
        #expect(years[0].count == 2)
        #expect(years[0].value == 30)
    }

    @Test("Groups are sorted by value, the most valuable first")
    func groupsByValue() throws {
        store.item("Sofa", price: 800, room: store.room("Living Room"))
        store.item("Desk", price: 300, room: store.room("Office"))
        let groups = InventoryStatistics(items: try store.items()).groups(by: .room)
        #expect(groups.map(\.title) == ["Living Room", "Office"])
    }

    @Test("An empty inventory has no average")
    func empty() {
        let statistics = InventoryStatistics(items: [])
        #expect(statistics.averagePrice == 0)
        #expect(statistics.purchasesPerYear.isEmpty)
    }
}
