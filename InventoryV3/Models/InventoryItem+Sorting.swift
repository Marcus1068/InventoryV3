//
//  InventoryItem+Sorting.swift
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

/// Comparable values for the columns of the inventory table. Missing relationships sort as
/// empty names; items without a warranty sort before all others.
extension InventoryItem {
    var roomName: String { room?.name ?? "" }
    var brandName: String { brand?.name ?? "" }
    var categoryName: String { category?.name ?? "" }
    var ownerName: String { owner?.name ?? "" }

    /// The day the warranty starts: the purchase date, or the day the item was added when the
    /// purchase date is unknown.
    var warrantyStart: Date { purchaseDate ?? dateAdded }

    /// The day the warranty ends, or nil if the item has none.
    var warrantyEnd: Date? {
        guard warrantyMonths > 0 else { return nil }
        return Calendar.current.date(byAdding: .month, value: warrantyMonths, to: warrantyStart)
    }

    /// `warrantyEnd` as a sortable value: `.distantPast` for items without a warranty.
    var warrantyEndSortKey: Date { warrantyEnd ?? .distantPast }

    /// `purchaseDate` as a sortable value: `.distantPast` for items without one.
    var purchaseDateSortKey: Date { purchaseDate ?? .distantPast }
}
