//
//  PurchaseDateTests.swift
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

@Suite("Purchase date")
struct PurchaseDateTests {
    let store: TestModelStore

    init() throws {
        store = try TestModelStore()
    }

    @Test("The warranty starts on the purchase date when it is known")
    func warrantyFromPurchase() throws {
        let item = store.item("Laptop")
        item.dateAdded = try Date("2026-06-01T12:00:00Z", strategy: .iso8601)
        item.purchaseDate = try Date("2025-06-01T12:00:00Z", strategy: .iso8601)
        item.warrantyMonths = 24
        #expect(item.warrantyStart == item.purchaseDate)
        let purchased = try #require(item.purchaseDate)
        #expect(item.warrantyEnd == Calendar.current.date(byAdding: .month, value: 24, to: purchased))
    }

    @Test("Without a purchase date the warranty starts when the item was added")
    func warrantyFromAdded() {
        let item = store.item("Laptop")
        item.warrantyMonths = 12
        #expect(item.purchaseDate == nil)
        #expect(item.warrantyStart == item.dateAdded)
        #expect(item.purchaseDateSortKey == .distantPast)
    }

    @Test("A duplicate keeps the purchase date")
    func duplicate() throws {
        let item = store.item("Chair")
        item.purchaseDate = try Date("2024-03-01T00:00:00Z", strategy: .iso8601)
        #expect(item.duplicate(in: store.context).purchaseDate == item.purchaseDate)
    }

    @Test("A new item starts with today, an existing one keeps an unknown date")
    func formDefaults() throws {
        let newItem = AddEditInventoryViewModel(item: nil)
        #expect(newItem.purchaseDate.map { Calendar.current.isDateInToday($0) } == true)
        let old = store.item("Old")
        old.dateAdded = try Date("2024-02-01T12:00:00Z", strategy: .iso8601)
        let existing = AddEditInventoryViewModel(item: old)
        #expect(existing.hasPurchaseDate == false)
        existing.hasPurchaseDate = true
        #expect(existing.purchaseDate == old.dateAdded)
        existing.hasPurchaseDate = false
        #expect(existing.purchaseDate == nil)
    }

    @Test("CSV files without a purchase date column still import")
    func olderCSV() throws {
        let columns = try #require(CSVImportColumns(header: ["name", "dateAdded"]))
        #expect(columns.purchaseDate == nil)
        #expect(CSVFormat.header.contains(",purchaseDate,"))
    }
}
