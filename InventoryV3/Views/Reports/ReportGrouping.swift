//
//  ReportGrouping.swift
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

/// What a report groups its items by.
enum ReportGrouping: String, CaseIterable, Identifiable {
    case room
    case category
    case owner
    case brand

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .room: "Room"
        case .category: "Category"
        case .owner: "Owner"
        case .brand: "Brand"
        }
    }

    /// The heading for items that belong to no room, category, owner or brand.
    var missingTitle: LocalizedStringResource {
        switch self {
        case .room: "No Room"
        case .category: "No Category"
        case .owner: "No Owner"
        case .brand: "No Brand"
        }
    }

    /// The symbol for items that belong to no room, category, owner or brand.
    var missingSymbolName: String {
        switch self {
        case .room: "house"
        case .category: "square.grid.2x2"
        case .owner: "person.fill"
        case .brand: "tag"
        }
    }

    /// The room, category, owner or brand that `item` belongs to.
    func collection(of item: InventoryItem) -> (any ManagedCollection)? {
        switch self {
        case .room: item.room
        case .category: item.category
        case .owner: item.owner
        case .brand: item.brand
        }
    }
}
