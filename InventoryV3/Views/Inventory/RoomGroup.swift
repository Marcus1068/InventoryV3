//
//  RoomGroup.swift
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
import SwiftData

/// Inventory items of one room, as shown in the grid sections and the report.
struct RoomGroup: Identifiable {
    /// `nil` for items without a room.
    let room: Room?
    let items: [InventoryItem]

    var id: PersistentIdentifier? { room?.persistentModelID }

    /// Groups `items` by room. Rooms are sorted by name, items without a room come last,
    /// and the items in each group are sorted by name.
    static func grouping(_ items: [InventoryItem]) -> [RoomGroup] {
        Dictionary(grouping: items) { $0.room }
            .map { RoomGroup(room: $0.key, items: $0.value.sorted(using: SortDescriptor(\.name))) }
            .sorted { lhs, rhs in
                switch (lhs.room?.name, rhs.room?.name) {
                case (let lhsName?, let rhsName?): lhsName.localizedStandardCompare(rhsName) == .orderedAscending
                case (nil, _): false
                case (_, nil): true
                }
            }
    }
}
