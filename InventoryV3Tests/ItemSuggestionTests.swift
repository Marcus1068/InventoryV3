//
//  ItemSuggestionTests.swift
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

@Suite("Room, brand and category suggestions")
struct ItemSuggestionTests {
    let store: TestModelStore

    init() throws {
        store = try TestModelStore()
    }

    @Test("Choices list each name once, trimmed, and end with none")
    func choices() {
        let choices = ItemSuggester.choices(from: ["Kitchen", " kitchen ", "", "Office", "None"])
        #expect(choices == ["Kitchen", "Office", "none"])
        #expect(ItemSuggester.choices(from: []).isEmpty)
    }

    @Test("A suggestion fills only what is still empty, matching names loosely")
    func applyFillsEmptyFields() {
        let kitchen = store.room("Kitchen")
        let office = store.room("Office")
        let brand = Brand()
        brand.name = "Bosch"
        store.context.insert(brand)
        let category = ItemCategory()
        category.name = "Appliances"
        store.context.insert(category)

        let viewModel = AddEditInventoryViewModel(item: nil)
        viewModel.name = "Dishwasher"
        viewModel.selectedRoom = office
        #expect(viewModel.canSuggestClassification)

        let filled = viewModel.apply(
            ItemSuggestion(roomName: "Kitchen", brandName: "bosch ", categoryName: "Appliances"),
            rooms: [kitchen, office],
            brands: [brand],
            categories: [category]
        )
        #expect(filled == 2)
        #expect(viewModel.selectedRoom === office)
        #expect(viewModel.selectedBrand === brand)
        #expect(viewModel.selectedCategory === category)
        #expect(!viewModel.canSuggestClassification)
    }

    @Test("Names that do not exist are ignored")
    func unknownNames() {
        let viewModel = AddEditInventoryViewModel(item: nil)
        viewModel.name = "Lamp"
        let filled = viewModel.apply(
            ItemSuggestion(roomName: "Attic", brandName: nil, categoryName: nil),
            rooms: [store.room("Kitchen")],
            brands: [],
            categories: []
        )
        #expect(filled == 0)
        #expect(viewModel.selectedRoom == nil)
    }

    @Test("Without a name there is nothing to suggest from")
    func needsName() {
        let viewModel = AddEditInventoryViewModel(item: nil)
        viewModel.name = "  "
        #expect(!viewModel.canSuggestClassification)
    }
}
