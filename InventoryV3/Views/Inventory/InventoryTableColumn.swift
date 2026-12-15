//
//  InventoryTableColumn.swift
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

import SwiftUI

/// The columns of the inventory table that can be hidden. The raw value is the column's
/// customization id, which saved layouts refer to, so it must not change.
enum InventoryTableColumn: String, CaseIterable, Identifiable {
    case room
    case brand
    case category
    case owner
    case price
    case quantity
    case value
    case purchased
    case added
    case warrantyUntil

    var id: String { rawValue }

    var title: LocalizedStringResource {
        switch self {
        case .room: "Room"
        case .brand: "Brand"
        case .category: "Category"
        case .owner: "Owner"
        case .price: "Price"
        case .quantity: "Quantity"
        case .value: "Value"
        case .purchased: "Purchased"
        case .added: "Added"
        case .warrantyUntil: "Warranty Until"
        }
    }
}

extension TableColumnCustomization {
    /// Whether `column` is shown; columns are shown unless hidden.
    func isShown(_ column: InventoryTableColumn) -> Bool {
        self[visibility: column.rawValue] != .hidden
    }

    mutating func setShown(_ column: InventoryTableColumn, _ isShown: Bool) {
        self[visibility: column.rawValue] = isShown ? .visible : .hidden
    }
}
