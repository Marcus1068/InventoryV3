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
    /// The search matches item names, ignoring case and diacritics.
    func apply(to items: [InventoryItem]) -> [InventoryItem] {
        items.filter(matches)
    }

    func matches(_ item: InventoryItem) -> Bool {
        let matchesSearch = searchText.isEmpty || item.name.localizedStandardContains(searchText)
        let matchesRoom = room == nil || item.room == room
        let matchesOwner = owner == nil || item.owner == owner
        return matchesSearch && matchesRoom && matchesOwner && scope.includes(item)
    }
}
