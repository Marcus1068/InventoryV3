//
//  DamageClaim.swift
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

/// A loss to report to the insurance: what happened, when, and which items are affected.
struct DamageClaim: Equatable {
    var incident: DamageIncident = .burglary
    var date: Date = .now
    var description = ""
    var itemIDs: Set<InventoryItem.ID> = []

    /// The affected items of `items`, sorted by name.
    func items(from items: [InventoryItem]) -> [InventoryItem] {
        items
            .filter { itemIDs.contains($0.id) }
            .sorted { $0.name.localizedStandardCompare($1.name) == .orderedAscending }
    }

    /// Adds `item` to the claim, or removes it if it is already in it.
    mutating func toggle(_ item: InventoryItem) {
        if itemIDs.contains(item.id) {
            itemIDs.remove(item.id)
        } else {
            itemIDs.insert(item.id)
        }
    }

    /// Whether `item` matches the search `text` by name, room, brand, category or serial number.
    static func item(_ item: InventoryItem, matches text: String) -> Bool {
        let query = text.trimmingCharacters(in: .whitespaces)
        guard !query.isEmpty else { return true }
        return [item.name, item.roomName, item.brandName, item.categoryName, item.serialNumber]
            .contains { $0.localizedStandardContains(query) }
    }
}
