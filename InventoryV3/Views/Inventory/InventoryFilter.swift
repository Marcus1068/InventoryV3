//
//  InventoryFilter.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 14.12.26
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

/// The search text and room/owner selection of the inventory grid.
struct InventoryFilter {
    var searchText = ""
    var room: Room?
    var owner: Owner?
    /// Owned items by default; lent out or gone items on request.
    var scope = InventoryScope.inStock

    /// Whether any criterion is set.
    var isActive: Bool {
        !searchText.isEmpty || room != nil || owner != nil || scope != .inStock
    }

    /// The items matching every set criterion, in their original order.
    func apply(to items: [InventoryItem]) -> [InventoryItem] {
        items.filter(matches)
    }

    func matches(_ item: InventoryItem) -> Bool {
        let matchesSearch = Self.matches(item, search: searchText)
        let matchesRoom = room == nil || item.room == room
        let matchesOwner = owner == nil || item.owner == owner
        return matchesSearch && matchesRoom && matchesOwner && scope.includes(item)
    }

    /// Whether `item` matches `search`, ignoring case and diacritics. Every word of the search
    /// must appear in the name, serial number, notes, brand, category, room, owner or the person
    /// the item is lent to, so "bosch keller" finds a Bosch item in the basement called "Keller".
    static func matches(_ item: InventoryItem, search: String) -> Bool {
        let words = search.split(whereSeparator: \.isWhitespace)
        guard !words.isEmpty else { return true }
        let fields = searchableFields(of: item)
        return words.allSatisfy { word in
            fields.contains { $0.localizedStandardContains(word) }
        }
    }

    /// The texts of `item` the search looks at.
    static func searchableFields(of item: InventoryItem) -> [String] {
        [
            item.name, item.serialNumber, item.remark, item.lentTo,
            item.brand?.name, item.category?.name, item.room?.name, item.owner?.name
        ]
        .compactMap { $0 }
        .filter { !$0.isEmpty }
    }
}
