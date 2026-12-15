//
//  ItemStatusTests.swift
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

@Suite("Item status")
struct ItemStatusTests {
    let store: TestModelStore

    init() throws {
        store = try TestModelStore()
    }

    @Test("Lending stores the borrower and dates; marking it returned clears them")
    func lending() {
        let item = store.item("Drill")
        var draft = ItemStatusDraft(item: item)
        draft.isLent = true
        draft.lentTo = "  Tom "
        draft.hasReturnDate = true
        draft.apply(to: item)

        #expect(item.isLent)
        #expect(item.lentTo == "Tom")
        #expect(item.returnDate != nil)

        item.markReturned()
        #expect(!item.isLent)
        #expect(item.lentDate == nil)
        #expect(item.returnDate == nil)
    }

    @Test("Lending without a name leaves the item at home")
    func lendingWithoutName() {
        let item = store.item("Drill")
        var draft = ItemStatusDraft(item: item)
        draft.isLent = true
        draft.lentTo = " "
        draft.apply(to: item)
        #expect(!item.isLent)
        #expect(item.lentDate == nil)
    }

    @Test("An item that is gone is no longer lent, and only a sold item keeps a sale price")
    func disposal() {
        let item = store.item("Bike")
        item.lentTo = "Anna"
        var draft = ItemStatusDraft(item: item)
        draft.disposal = .givenAway
        draft.salePrice = 99
        draft.apply(to: item)

        #expect(item.disposal == .givenAway)
        #expect(item.disposalDate != nil)
        #expect(item.salePrice == nil)
        #expect(!item.isLent)
        #expect(item.lentTo.isEmpty)
        #expect(!item.isInStock)

        draft.disposal = .sold
        draft.apply(to: item)
        #expect(item.salePrice == 99)

        draft.disposal = nil
        draft.apply(to: item)
        #expect(item.isInStock)
        #expect(item.disposalDate == nil)
        #expect(item.salePrice == nil)
    }

    @Test("A return date before today is overdue")
    func overdue() throws {
        let now = try Date("2026-12-15T12:00:00Z", strategy: .iso8601)
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = .gmt
        let item = store.item("Drill")
        item.lentTo = "Tom"
        item.returnDate = try Date("2026-12-15T08:00:00Z", strategy: .iso8601)
        #expect(!item.isReturnOverdue(at: now, calendar: calendar))
        item.returnDate = try Date("2026-12-14T08:00:00Z", strategy: .iso8601)
        #expect(item.isReturnOverdue(at: now, calendar: calendar))
    }

    @Test("Scopes split the inventory into owned, lent out and gone items")
    func scopes() {
        let home = store.item("Lamp")
        let lent = store.item("Drill")
        lent.lentTo = "Tom"
        let sold = store.item("Bike")
        sold.disposal = .sold

        #expect(InventoryScope.inStock.includes(home))
        #expect(InventoryScope.inStock.includes(lent))
        #expect(!InventoryScope.inStock.includes(sold))
        #expect(InventoryScope.lent.includes(lent))
        #expect(!InventoryScope.lent.includes(home))
        #expect(InventoryScope.retired.includes(sold))
        #expect([home, lent, sold].inStock.map(\.name) == ["Lamp", "Drill"])
    }

    @Test("Items that are gone leave the totals and reports")
    func reportsLeaveOutGoneItems() {
        let lamp = store.item("Lamp", price: 100)
        lamp.warrantyMonths = 24
        let bike = store.item("Bike", price: 900)
        bike.warrantyMonths = 24
        bike.disposal = .disposed
        let items = [lamp, bike]

        #expect(InventoryStatistics(items: items).totalValue == 100)
        #expect(WarrantyReport(items: items, horizon: .twelveMonths).items.map(\.name) == ["Lamp"])
        #expect(CompletenessReport(items: items).itemCount == 1)
        #expect(InventoryReportOptions().items(from: items).map(\.name) == ["Lamp"])
        #expect(ManagedCollectionSummary(items: items).totalValue == 100)
    }

    @Test("A copy starts out owned and at home")
    func duplicateResetsStatus() {
        let item = store.item("Drill")
        item.lentTo = "Tom"
        item.disposal = .sold
        let copy = item.duplicate(in: store.context)
        #expect(copy.isInStock)
        #expect(copy.lentTo.isEmpty)
    }
}
