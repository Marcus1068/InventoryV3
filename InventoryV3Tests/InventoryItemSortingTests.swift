//
//  InventoryItemSortingTests.swift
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

@Suite("Inventory table sort keys")
struct InventoryItemSortingTests {
    let store: TestModelStore

    init() throws {
        store = try TestModelStore()
    }

    @Test("Relationship names are empty when the relationship is missing")
    func missingRelationships() {
        let item = store.item("Lamp")
        #expect(item.roomName.isEmpty)
        #expect(item.brandName.isEmpty)
        #expect(item.categoryName.isEmpty)
        #expect(item.ownerName.isEmpty)
    }

    @Test("Relationship names come from the related models")
    func relationshipNames() {
        let item = store.item("Lamp", room: store.room("Office"), owner: store.owner("Anna"))
        #expect(item.roomName == "Office")
        #expect(item.ownerName == "Anna")
    }

    @Test("The warranty ends the given number of months after the item was added")
    func warrantyEnd() throws {
        let item = store.item("TV")
        item.dateAdded = try #require(Calendar.current.date(from: DateComponents(year: 2026, month: 1, day: 15)))
        item.warrantyMonths = 24
        let expected = Calendar.current.date(from: DateComponents(year: 2028, month: 1, day: 15))
        #expect(item.warrantyEnd == expected)
        #expect(item.warrantyEndSortKey == expected)
    }

    @Test("Items without a warranty sort before items with one")
    func noWarranty() {
        let without = store.item("Chair")
        let with = store.item("TV")
        with.warrantyMonths = 12
        #expect(without.warrantyEnd == nil)
        #expect(without.warrantyEndSortKey < with.warrantyEndSortKey)
    }
}
