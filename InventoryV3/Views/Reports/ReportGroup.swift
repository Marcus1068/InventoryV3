//
//  ReportGroup.swift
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
import SwiftData

/// The items of one room, category, owner or brand in a report.
struct ReportGroup: Identifiable {
    /// `nil` for the items that belong to none.
    let id: PersistentIdentifier?
    let title: String
    let symbolName: String
    let imageData: Data?
    /// Sorted by name.
    let items: [InventoryItem]

    var totalPrice: Double { items.totalPrice }

    /// Groups `items` by `grouping`. Groups are sorted by title, the items that belong to none
    /// come last, and the items in each group are sorted by name.
    static func grouping(_ items: [InventoryItem], by grouping: ReportGrouping) -> [ReportGroup] {
        Dictionary(grouping: items) { grouping.collection(of: $0)?.persistentModelID }
            .map { id, members in
                let collection = members.first.flatMap { grouping.collection(of: $0) }
                return ReportGroup(
                    id: id,
                    title: collection?.name ?? String(localized: grouping.missingTitle),
                    symbolName: collection?.symbolName ?? grouping.missingSymbolName,
                    imageData: collection?.coverImageData,
                    items: members.sorted { $0.name.localizedStandardCompare($1.name) == .orderedAscending }
                )
            }
            .sorted { lhs, rhs in
                switch (lhs.id, rhs.id) {
                case (nil, _): false
                case (_, nil): true
                default: lhs.title.localizedStandardCompare(rhs.title) == .orderedAscending
                }
            }
    }
}
