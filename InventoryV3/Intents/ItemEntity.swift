//
//  ItemEntity.swift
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

import AppIntents
import Foundation

/// An inventory item as Siri, Shortcuts and Spotlight see it: a copy of its main details.
/// Its id is the item's UUID, which stays the same on every device.
struct ItemEntity: AppEntity {
    static let typeDisplayRepresentation = TypeDisplayRepresentation(
        name: "Item",
        numericFormat: "\(placeholder: .int) items"
    )
    static let defaultQuery = ItemEntityQuery()

    let id: UUID

    @Property(title: "Name")
    var name: String

    @Property(title: "Room")
    var roomName: String

    @Property(title: "Brand")
    var brandName: String

    @Property(title: "Category")
    var categoryName: String

    @Property(title: "Serial Number")
    var serialNumber: String

    @Property(title: "Value")
    var value: Double

    @Property(title: "Warranty Until")
    var warrantyEnd: Date?

    @Property(title: "Lent To")
    var lentTo: String

    /// The category's symbol, for the picture next to the name.
    let symbolName: String

    @MainActor
    init(_ item: InventoryItem) {
        id = item.id
        symbolName = item.category?.displaySymbolName ?? ItemCategory.fallbackSymbolName
        name = item.name
        roomName = item.roomName
        brandName = item.brandName
        categoryName = item.category?.name ?? ""
        serialNumber = item.serialNumber
        value = item.totalValue
        warrantyEnd = item.warrantyEnd
        lentTo = item.isLent ? item.lentTo : ""
    }

    var displayRepresentation: DisplayRepresentation {
        DisplayRepresentation(
            title: "\(name)",
            subtitle: roomName.isEmpty ? nil : "\(roomName)",
            image: DisplayRepresentation.Image(systemName: symbolName)
        )
    }
}
