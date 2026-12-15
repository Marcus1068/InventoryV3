//
//  SpotlightItemContentTests.swift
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
import SwiftData
import Testing
@testable import InventoryV3

@Suite("Spotlight entries")
struct SpotlightItemContentTests {
    @Test("An entry shows brand, category, room and price, and finds the related names")
    func fullItem() throws {
        let store = try TestModelStore()
        let bathroom = store.room("Bathroom")
        let anna = store.owner("Anna")
        let item = store.item("Airwrap", price: 499, room: bathroom, owner: anna)
        let brand = Brand()
        brand.name = "Dyson"
        let category = ItemCategory()
        category.name = "Appliances"
        store.context.insert(brand)
        store.context.insert(category)
        item.brand = brand
        item.category = category
        item.serialNumber = "SN-1"

        let content = SpotlightItemContent(item: item)
        let price = 499.0.formatted(.currency(code: InventoryItemPresentation.currencyCode))
        #expect(content.identifier == item.id.uuidString)
        #expect(content.title == "Airwrap")
        #expect(content.details == "Dyson · Appliances · Bathroom · \(price)")
        #expect(content.keywords == ["Bathroom", "Dyson", "Appliances", "Anna", "SN-1"])
    }

    @Test("Missing details and a zero price are left out")
    func bareItem() throws {
        let store = try TestModelStore()
        let content = SpotlightItemContent(item: store.item("Lamp"))
        #expect(content.details.isEmpty)
        #expect(content.keywords.isEmpty)
    }

    @Test("A Spotlight result leads back to the item id")
    func identifier() throws {
        let store = try TestModelStore()
        let item = store.item("Lamp")
        #expect(SpotlightItemContent.itemID(from: SpotlightItemContent(item: item).identifier) == item.id)
        #expect(SpotlightItemContent.itemID(from: "not-an-id") == nil)
    }
}
