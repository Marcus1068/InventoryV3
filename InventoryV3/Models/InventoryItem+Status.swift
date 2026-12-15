//
//  InventoryItem+Status.swift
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

extension InventoryItem {
    /// Why the item left the inventory; `nil` while it is still owned.
    var disposal: ItemDisposal? {
        get { disposalKind.flatMap(ItemDisposal.init(rawValue:)) }
        set { disposalKind = newValue?.rawValue }
    }

    /// Whether the item is still owned, lent out or not. Only these count towards totals and reports.
    var isInStock: Bool { disposal == nil }

    /// Whether the item is lent to someone right now.
    var isLent: Bool { isInStock && !lentTo.trimmingCharacters(in: .whitespaces).isEmpty }

    /// Whether a lent item should have come back before `date`.
    func isReturnOverdue(at date: Date = .now, calendar: Calendar = .current) -> Bool {
        guard isLent, let returnDate else { return false }
        return calendar.startOfDay(for: returnDate) < calendar.startOfDay(for: date)
    }

    /// Marks a lent item as back home.
    func markReturned() {
        lentTo = ""
        lentDate = nil
        returnDate = nil
    }
}

extension Sequence<InventoryItem> {
    /// The items still owned: sold, disposed of and given away items are left out.
    var inStock: [InventoryItem] { filter(\.isInStock) }
}
