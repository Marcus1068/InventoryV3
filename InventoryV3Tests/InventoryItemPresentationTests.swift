//
//  InventoryItemPresentationTests.swift
//  InventoryV3Tests
//
//  Created by Marcus Deuß on 14.12.26.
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

@Suite("Inventory item presentation")
struct InventoryItemPresentationTests {
    let store: TestModelStore

    init() throws {
        store = try TestModelStore()
    }

    private func makeItem(_ name: String = "MacBook Pro") -> InventoryItem {
        store.item(name)
    }

    @Test("An item without a name is shown as Unnamed")
    func unnamed() {
        #expect(InventoryItemPresentation(item: makeItem("")).title == "Unnamed")
    }

    @Test("The subtitle combines brand and category, skipping missing ones")
    func subtitle() {
        let item = makeItem()
        #expect(InventoryItemPresentation(item: item).subtitle == nil)

        let brand = Brand()
        brand.name = "Apple"
        item.brand = brand
        #expect(InventoryItemPresentation(item: item).subtitle == "Apple")

        let category = ItemCategory()
        category.name = "Electronics"
        item.category = category
        #expect(InventoryItemPresentation(item: item).subtitle == "Apple · Electronics")

        #expect(InventoryItemPresentation(item: item).shortSubtitle == "Apple")
        #expect(InventoryItemPresentation(item: item).subtitleParts == ["Apple", "Electronics"])

        item.brand = nil
        #expect(InventoryItemPresentation(item: item).subtitle == "Electronics")
        #expect(InventoryItemPresentation(item: item).shortSubtitle == "Electronics")
    }

    @Test("A zero price is hidden")
    func price() {
        let item = makeItem()
        #expect(InventoryItemPresentation(item: item).price == nil)
        item.price = 2499
        #expect(InventoryItemPresentation(item: item).price == 2499)
    }

    @Test("The warranty runs for the given months from the date added")
    func warranty() throws {
        let item = makeItem()
        item.dateAdded = try Date("2025-01-15T12:00:00Z", strategy: .iso8601)
        #expect(InventoryItemPresentation(item: item).warrantyEnd == nil)
        #expect(!InventoryItemPresentation(item: item).hasActiveWarranty())

        item.warrantyMonths = 24
        let presentation = InventoryItemPresentation(item: item)
        let end = try #require(presentation.warrantyEnd)
        #expect(Calendar.current.dateComponents([.month], from: item.dateAdded, to: end).month == 24)
        #expect(presentation.hasActiveWarranty(at: try Date("2026-12-14T00:00:00Z", strategy: .iso8601)))
        #expect(!presentation.hasActiveWarranty(at: try Date("2027-02-01T00:00:00Z", strategy: .iso8601)))
    }

    @Test("Placeholder uses the category symbol, or a box without category")
    func placeholder() {
        let item = makeItem()
        #expect(InventoryItemPresentation(item: item).placeholderSymbol == "shippingbox")
        #expect(InventoryItemPresentation(item: item).placeholderColorKey.isEmpty)
        #expect(InventoryItemPresentation(item: item).placeholderColorName == nil)

        let category = ItemCategory()
        category.name = "Tools"
        category.sfSymbol = "hammer"
        item.category = category
        #expect(InventoryItemPresentation(item: item).placeholderSymbol == "hammer")
        #expect(InventoryItemPresentation(item: item).placeholderColorKey == "Tools")
        #expect(InventoryItemPresentation(item: item).placeholderColorName == nil)
        category.symbolColor = SymbolColor.mint.rawValue
        #expect(InventoryItemPresentation(item: item).placeholderColorName == "mint")
    }

    @Test("The accessibility label reads all visible information in one sentence")
    func accessibilityLabel() throws {
        let item = makeItem()
        let brand = Brand()
        brand.name = "Apple"
        item.brand = brand
        item.price = 10
        item.warrantyMonths = 12
        item.dateAdded = .now
        item.pdfData = Data([0x25])

        let label = InventoryItemPresentation(item: item).accessibilityLabel()
        let price = 10.0.formatted(.currency(code: InventoryItemPresentation.currencyCode))

        #expect(label == "MacBook Pro, Apple, \(price), under warranty, document attached")
        #expect(InventoryItemPresentation(item: makeItem("Lamp")).accessibilityLabel() == "Lamp")
    }
}
