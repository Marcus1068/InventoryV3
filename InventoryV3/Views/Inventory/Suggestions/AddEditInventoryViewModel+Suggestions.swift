//
//  AddEditInventoryViewModel+Suggestions.swift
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

extension AddEditInventoryViewModel {
    /// Whether a suggestion could still fill something: a name is entered and the room, brand
    /// or category is not picked yet.
    var canSuggestClassification: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty
            && (selectedRoom == nil || selectedBrand == nil || selectedCategory == nil)
    }

    /// Fills in the suggested room, brand and category where none is picked yet; what the
    /// person already chose stays. Returns how many fields were filled.
    @discardableResult
    func apply(
        _ suggestion: ItemSuggestion,
        rooms: [Room],
        brands: [Brand],
        categories: [ItemCategory]
    ) -> Int {
        var filled = 0
        if selectedRoom == nil, let room = Self.model(named: suggestion.roomName, in: rooms) {
            selectedRoom = room
            filled += 1
        }
        if selectedBrand == nil, let brand = Self.model(named: suggestion.brandName, in: brands) {
            selectedBrand = brand
            filled += 1
        }
        if selectedCategory == nil, let category = Self.model(named: suggestion.categoryName, in: categories) {
            selectedCategory = category
            filled += 1
        }
        return filled
    }

    private static func model<Model: NamedModel>(named name: String?, in models: [Model]) -> Model? {
        guard let name else { return nil }
        let key = NameMatching.key(for: name)
        return models.first { NameMatching.key(for: $0.name) == key }
    }
}
