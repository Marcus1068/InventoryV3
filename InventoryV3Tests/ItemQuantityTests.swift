//
//  ItemQuantityTests.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 16.12.26.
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
import Testing
@testable import InventoryV3

@Suite("Item quantity")
struct ItemQuantityTests {
    let store: TestModelStore

    init() throws {
        store = try TestModelStore()
    }

    @Test("The price is per piece; values and totals multiply by the quantity")
    func totals() {
        let chairs = store.item("Chair", price: 89)
        chairs.quantity = 6
        let table = store.item("Table", price: 450)
        #expect(chairs.totalValue == 534)
        #expect(table.totalValue == 450)
        #expect([chairs, table].totalPrice == 984)
        #expect([chairs, table].totalPieces == 7)
    }

    @Test("A quantity below one counts as one piece")
    func atLeastOne() {
        let lamp = store.item("Lamp", price: 40)
        lamp.quantity = 0
        #expect(lamp.pieces == 1)
        #expect(lamp.totalValue == 40)
        lamp.quantity = -3
        #expect(lamp.pieces == 1)
    }

    @Test("Several pieces show the unit price and how the value adds up")
    func labels() {
        let unit = 89.0.formatted(.currency(code: "EUR"))
        #expect(ItemPriceText.priceLabel(89, quantity: 1, currencyCode: "EUR") == unit)
        let total = 534.0.formatted(.currency(code: "EUR"))
        #expect(ItemPriceText.priceLabel(89, quantity: 6, currencyCode: "EUR") == "6 × \(unit)")
        #expect(ItemPriceText.valueLabel(89, quantity: 6, currencyCode: "EUR") == "6 × \(unit) = \(total)")
        #expect(ItemPriceText.valueLabel(89, quantity: 1, currencyCode: "EUR") == unit)
    }

    @Test("Statistics and summaries rank by value and average per piece")
    func statistics() {
        let chairs = store.item("Chair", price: 100)
        chairs.quantity = 6
        let television = store.item("TV", price: 500)
        let statistics = InventoryStatistics(items: [chairs, television])
        #expect(statistics.totalValue == 1100)
        #expect(statistics.mostValuable.map(\.name) == ["Chair", "TV"])
        #expect(abs(statistics.averagePrice - 1100.0 / 7) < 0.001)
        #expect(ManagedCollectionSummary(items: [television, chairs]).previewItems.map(\.name) == ["Chair", "TV"])
    }

    @Test("A copy keeps the quantity")
    func duplicate() {
        let chairs = store.item("Chair", price: 89)
        chairs.quantity = 6
        #expect(chairs.duplicate(in: store.context).quantity == 6)
    }

    @Test("CSV files without a quantity column import one piece")
    func csvWithoutQuantity() throws {
        let result = ExportImportViewModel().parseAndInsert(csv: "name,price\nDesk,250", into: store.context)
        #expect(result.imported == 1)
        let desk = try #require(try store.items().first)
        #expect(desk.quantity == 1)
    }
}
