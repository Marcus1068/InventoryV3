//
//  ManagedCollectionSummaryTests.swift
//  InventoryV3Tests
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

@Suite("Manage card summary")
struct ManagedCollectionSummaryTests {
    let store: TestModelStore

    init() throws {
        store = try TestModelStore()
    }

    @Test("An empty collection has no items, no value and no thumbnails")
    func empty() {
        let summary = ManagedCollectionSummary(items: [])
        #expect(summary.itemCount == 0)
        #expect(summary.totalValue == 0)
        #expect(summary.activeWarrantyCount == 0)
        #expect(summary.previewItems.isEmpty)
        #expect(summary.hiddenItemCount == 0)
    }

    @Test("Count and total value cover all items")
    func countAndTotal() {
        let items = [store.item("Lamp", price: 40), store.item("Sofa", price: 900), store.item("Rug")]
        let summary = ManagedCollectionSummary(items: items)
        #expect(summary.itemCount == 3)
        #expect(summary.totalValue == 940)
    }

    @Test("Thumbnails show the most valuable items, ties by name, and the rest is counted")
    func previewOrder() {
        let items = [
            store.item("Chair", price: 50),
            store.item("TV", price: 1200),
            store.item("Armchair", price: 50),
            store.item("Plant", price: 10),
            store.item("Mirror")
        ]
        let summary = ManagedCollectionSummary(items: items)
        #expect(summary.previewItems.map(\.name) == ["TV", "Armchair", "Chair"])
        #expect(summary.hiddenItemCount == 2)
    }

    @Test("Only warranties still running at the given date are counted")
    func warranties() throws {
        let start = try #require(Calendar.current.date(from: DateComponents(year: 2026, month: 1, day: 1)))
        let running = store.item("Laptop")
        running.dateAdded = start
        running.warrantyMonths = 24
        let expired = store.item("Phone")
        expired.dateAdded = start
        expired.warrantyMonths = 6
        let none = store.item("Desk")

        let date = try #require(Calendar.current.date(byAdding: .month, value: 12, to: start))
        let summary = ManagedCollectionSummary(items: [running, expired, none], at: date)
        #expect(summary.activeWarrantyCount == 1)
    }

    @Test("A room's summary is built from the items assigned to it")
    func roomItems() {
        let kitchen = store.room("Kitchen")
        store.item("Toaster", price: 30, room: kitchen)
        store.item("Kettle", price: 25, room: kitchen)
        store.item("Bike", price: 500)

        let summary = ManagedCollectionSummary(items: kitchen.items ?? [])
        #expect(summary.itemCount == 2)
        #expect(summary.totalValue == 55)
    }
}
