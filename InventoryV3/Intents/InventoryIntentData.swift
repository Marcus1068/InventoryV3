//
//  InventoryIntentData.swift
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

/// The data that Siri and Shortcuts ask for, read from the app's main model context.
/// Items that were sold, given away or thrown away are left out, as in the inventory.
enum InventoryIntentData {
    /// How many items a search or suggestion returns at most.
    static let resultLimit = 50

    private static var context: ModelContext { AppModelContainer.shared.mainContext }

    private static func itemsInStock() -> [InventoryItem] {
        let descriptor = FetchDescriptor<InventoryItem>(sortBy: [SortDescriptor(\.name)])
        return ((try? context.fetch(descriptor)) ?? []).inStock
    }

    static func items(withIDs identifiers: [UUID]) -> [ItemEntity] {
        let descriptor = FetchDescriptor<InventoryItem>(predicate: #Predicate { identifiers.contains($0.id) })
        return ((try? context.fetch(descriptor)) ?? []).map(ItemEntity.init)
    }

    /// Items whose name, serial number, brand, category or room contains `text`.
    static func items(matching text: String) -> [ItemEntity] {
        let text = text.trimmingCharacters(in: .whitespaces)
        guard !text.isEmpty else { return recentItems() }
        return itemsInStock()
            .filter { item in
                [item.name, item.serialNumber, item.brandName, item.category?.name ?? "", item.roomName]
                    .contains { $0.localizedStandardContains(text) }
            }
            .prefix(resultLimit)
            .map(ItemEntity.init)
    }

    /// The items added last.
    static func recentItems() -> [ItemEntity] {
        itemsInStock()
            .sorted { $0.dateAdded > $1.dateAdded }
            .prefix(resultLimit)
            .map(ItemEntity.init)
    }

    static func rooms() -> [RoomEntity] {
        let descriptor = FetchDescriptor<Room>(sortBy: [SortDescriptor(\.name)])
        return ((try? context.fetch(descriptor)) ?? []).map(RoomEntity.init)
    }

    /// The items of the room named `roomName`, or of all rooms when it is nil.
    static func items(inRoom roomName: String?) -> [InventoryItem] {
        let items = itemsInStock()
        guard let roomName else { return items }
        let key = NameMatching.key(for: roomName)
        return items.filter { NameMatching.key(for: $0.roomName) == key }
    }

    static func entities(inRoom roomName: String) -> [ItemEntity] {
        items(inRoom: roomName).map(ItemEntity.init)
    }

    /// Items whose warranty ends between today and `days` days from now, soonest first.
    static func expiringWarranties(withinDays days: Int, from date: Date = .now) -> [ItemEntity] {
        let end = Calendar.current.date(byAdding: .day, value: days, to: date) ?? date
        let start = Calendar.current.startOfDay(for: date)
        return itemsInStock()
            .filter { item in
                guard let warrantyEnd = item.warrantyEnd else { return false }
                return warrantyEnd >= start && warrantyEnd <= end
            }
            .sorted { ($0.warrantyEnd ?? .distantFuture) < ($1.warrantyEnd ?? .distantFuture) }
            .map(ItemEntity.init)
    }

    /// Items that are lent to someone.
    static func lentItems() -> [ItemEntity] {
        itemsInStock().filter(\.isLent).map(ItemEntity.init)
    }
}
