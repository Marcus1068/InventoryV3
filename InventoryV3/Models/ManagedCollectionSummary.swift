//
//  ManagedCollectionSummary.swift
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

/// The figures a Manage card and detail page show for a room, brand, category or owner,
/// derived from its items so they can be tested without rendering a view.
struct ManagedCollectionSummary {
    /// How many item thumbnails a card shows.
    static let previewLimit = 3

    let itemCount: Int
    let totalValue: Double
    let activeWarrantyCount: Int
    /// The most valuable items, for the thumbnail strip: highest value first, then by name.
    let previewItems: [InventoryItem]

    /// Items not in `previewItems`, shown as "+n".
    var hiddenItemCount: Int { itemCount - previewItems.count }

    /// Only items still owned are counted.
    init(items: [InventoryItem], at date: Date = .now) {
        let items = items.inStock
        itemCount = items.count
        totalValue = items.totalPrice
        activeWarrantyCount = items.count { InventoryItemPresentation(item: $0).hasActiveWarranty(at: date) }
        let byValue = items.sorted { lhs, rhs in
            if lhs.totalValue != rhs.totalValue { return lhs.totalValue > rhs.totalValue }
            return lhs.name.localizedStandardCompare(rhs.name) == .orderedAscending
        }
        previewItems = Array(byValue.prefix(Self.previewLimit))
    }
}
