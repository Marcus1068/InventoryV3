//
//  SpotlightItemContent.swift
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

/// What Spotlight shows and searches for one inventory item: its name, a line such as
/// "Dyson · Appliances · Bathroom · €499.00", and the names of its room, brand, category
/// and owner plus its serial number as keywords.
struct SpotlightItemContent: Equatable {
    let identifier: String
    let title: String
    let details: String
    let keywords: [String]

    init(item: InventoryItem) {
        identifier = item.id.uuidString
        title = item.name

        let names = [item.brand?.name, item.category?.name, item.room?.name]
            .compactMap { $0 }
            .filter { !$0.isEmpty }
        let price = item.price > 0
            ? [item.price.formatted(.currency(code: InventoryItemPresentation.currencyCode))]
            : []
        details = (names + price).joined(separator: " · ")

        keywords = [item.room?.name, item.brand?.name, item.category?.name, item.owner?.name, item.serialNumber]
            .compactMap { $0 }
            .filter { !$0.isEmpty }
    }

    /// The item id behind a Spotlight result, or nil if it is not one of ours.
    static func itemID(from identifier: String) -> InventoryItem.ID? {
        UUID(uuidString: identifier)
    }
}
