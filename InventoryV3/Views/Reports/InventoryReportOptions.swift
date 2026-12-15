//
//  InventoryReportOptions.swift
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

/// What the inventory report includes and how it is laid out.
struct InventoryReportOptions: Equatable {
    /// The rooms to include; empty includes all items, also those without a room.
    var roomIDs: Set<PersistentIdentifier> = []
    /// The owners to include; empty includes all.
    var ownerIDs: Set<PersistentIdentifier> = []
    /// The categories to include; empty includes all.
    var categoryIDs: Set<PersistentIdentifier> = []
    var grouping: ReportGrouping = .room
    var showsPhotos = true
    /// Appends the items' PDF documents, such as receipts, to the report.
    var attachesDocuments = false

    /// Whether the report leaves out some items.
    var isFiltered: Bool { !roomIDs.isEmpty || !ownerIDs.isEmpty || !categoryIDs.isEmpty }

    func includes(_ item: InventoryItem) -> Bool {
        Self.matches(item.room, roomIDs)
            && Self.matches(item.owner, ownerIDs)
            && Self.matches(item.category, categoryIDs)
    }

    /// The items of `items` the report includes, in their order.
    /// The owned items the report covers; items that are gone are left out.
    func items(from items: [InventoryItem]) -> [InventoryItem] {
        items.filter { $0.isInStock && includes($0) }
    }

    private static func matches(_ model: (any PersistentModel)?, _ ids: Set<PersistentIdentifier>) -> Bool {
        guard !ids.isEmpty else { return true }
        guard let model else { return false }
        return ids.contains(model.persistentModelID)
    }
}
