//
//  InventoryScope.swift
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

/// Which items the inventory shows: the ones owned, the ones lent out, or the ones gone.
enum InventoryScope: String, CaseIterable, Identifiable {
    case inStock
    case lent
    case retired

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .inStock: "Owned"
        case .lent: "Lent Out"
        case .retired: "Gone"
        }
    }

    /// Whether the choice is worth offering: once an item is lent or gone, or while a scope
    /// other than the owned items is picked.
    static func isOffered(for items: [InventoryItem], current: InventoryScope) -> Bool {
        current != .inStock || items.contains { $0.isLent || !$0.isInStock }
    }

    func includes(_ item: InventoryItem) -> Bool {
        switch self {
        case .inStock: item.isInStock
        case .lent: item.isLent
        case .retired: !item.isInStock
        }
    }
}
