//
//  InventoryFilterTests.swift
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

import Testing
@testable import InventoryV3

@Suite("Inventory filter")
struct InventoryFilterTests {
    let store: TestModelStore
    let office: Room
    let kitchen: Room
    let anna: Owner
    let tom: Owner
    let items: [InventoryItem]

    init() throws {
        store = try TestModelStore()
        office = store.room("Office")
        kitchen = store.room("Kitchen")
        anna = store.owner("Anna")
        tom = store.owner("Tom")
        items = [
            store.item("MacBook Pro", room: office, owner: anna),
            store.item("Monitor", room: office, owner: tom),
            store.item("Kühlschrank", room: kitchen, owner: anna),
            store.item("Toaster")
        ]
    }

    private func names(_ filter: InventoryFilter) -> [String] {
        filter.apply(to: items).map(\.name)
    }

    @Test("An empty filter is inactive and keeps every item in order")
    func emptyFilter() {
        let filter = InventoryFilter()
        #expect(!filter.isActive)
        #expect(names(filter) == ["MacBook Pro", "Monitor", "Kühlschrank", "Toaster"])
    }

    @Test("Search ignores case and diacritics", arguments: [
        ("macbook", ["MacBook Pro"]),
        ("MON", ["Monitor"]),
        ("kuhl", ["Kühlschrank"]),
        ("o", ["MacBook Pro", "Monitor", "Toaster"]),
        ("Laptop", [])
    ])
    func search(text: String, expected: [String]) {
        let filter = InventoryFilter(searchText: text)
        #expect(filter.isActive)
        #expect(names(filter) == expected)
    }

    @Test("Search looks at serial number, notes, brand, category, room, owner and borrower")
    func searchOtherFields() {
        items[0].serialNumber = "C02XK1ABJGH5"
        items[1].remark = "Hängt an der Wand"
        items[3].lentTo = "Nachbar Jens"
        let brand = Brand()
        brand.name = "Bosch"
        items[3].brand = brand
        #expect(names(InventoryFilter(searchText: "c02xk1")) == ["MacBook Pro"])
        #expect(names(InventoryFilter(searchText: "hangt")) == ["Monitor"])
        #expect(names(InventoryFilter(searchText: "jens")) == ["Toaster"])
        #expect(names(InventoryFilter(searchText: "bosch")) == ["Toaster"])
        #expect(names(InventoryFilter(searchText: "kitchen")) == ["Kühlschrank"])
        #expect(names(InventoryFilter(searchText: "Anna")) == ["MacBook Pro", "Kühlschrank"])
    }

    @Test("Every word of the search must match, in any field")
    func searchWords() {
        #expect(names(InventoryFilter(searchText: "office tom")) == ["Monitor"])
        #expect(names(InventoryFilter(searchText: "  anna   kitchen ")) == ["Kühlschrank"])
        #expect(names(InventoryFilter(searchText: "office kitchen")).isEmpty)
        #expect(names(InventoryFilter(searchText: "   ")).count == items.count)
    }

    @Test("The room filter keeps only items in that room")
    func roomFilter() {
        let filter = InventoryFilter(room: office)
        #expect(filter.isActive)
        #expect(names(filter) == ["MacBook Pro", "Monitor"])
    }

    @Test("The owner filter keeps only items of that owner")
    func ownerFilter() {
        #expect(names(InventoryFilter(owner: anna)) == ["MacBook Pro", "Kühlschrank"])
    }

    @Test("All criteria must match")
    func combinedCriteria() {
        #expect(names(InventoryFilter(room: office, owner: anna)) == ["MacBook Pro"])
        #expect(names(InventoryFilter(searchText: "mon", room: office, owner: anna)).isEmpty)
        #expect(names(InventoryFilter(room: kitchen, owner: tom)).isEmpty)
    }

    @Test("The total price of the filtered items")
    func filteredTotal() {
        items[0].price = 2499
        items[1].price = 300.5
        items[2].price = 899
        #expect(InventoryFilter(room: office).apply(to: items).totalPrice == 2799.5)
        #expect(items.totalPrice == 3698.5)
        #expect([InventoryItem]().totalPrice == 0)
    }
}
