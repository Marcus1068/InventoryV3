//
//  CompletenessReport.swift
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

/// Which items lack a photo, price, serial number, purchase date or receipt.
struct CompletenessReport {
    /// An item and the details it lacks.
    struct Entry: Identifiable {
        let item: InventoryItem
        let missing: [MissingDetail]

        var id: InventoryItem.ID { item.id }
    }

    /// The incomplete items: those lacking the most first, then by name.
    let entries: [Entry]
    let itemCount: Int

    var completeCount: Int { itemCount - entries.count }

    /// Only items still owned are checked.
    init(items: [InventoryItem]) {
        let items = items.inStock
        itemCount = items.count
        entries = items
            .map { item in Entry(item: item, missing: MissingDetail.allCases.filter { $0.isMissing(in: item) }) }
            .filter { !$0.missing.isEmpty }
            .sorted { lhs, rhs in
                if lhs.missing.count != rhs.missing.count { return lhs.missing.count > rhs.missing.count }
                return lhs.item.name.localizedStandardCompare(rhs.item.name) == .orderedAscending
            }
    }

    /// The entries lacking `detail`, or all entries if `detail` is nil.
    func entries(missing detail: MissingDetail?) -> [Entry] {
        guard let detail else { return entries }
        return entries.filter { $0.missing.contains(detail) }
    }

    /// The entries lacking `detail`, or all entries, as their items grouped by room, for the
    /// printed report.
    func roomGroups(missing detail: MissingDetail?) -> [ReportGroup] {
        ReportGroup.grouping(entries(missing: detail).map(\.item), by: .room)
    }

    /// What `item` lacks; empty for a complete item.
    func missingDetails(of item: InventoryItem) -> [MissingDetail] {
        entries.first { $0.item.id == item.id }?.missing ?? []
    }

    /// The number of items lacking `detail`.
    func count(missing detail: MissingDetail) -> Int {
        entries.count { $0.missing.contains(detail) }
    }
}
