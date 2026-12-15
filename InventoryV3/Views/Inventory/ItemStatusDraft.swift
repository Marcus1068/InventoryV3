//
//  ItemStatusDraft.swift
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

/// The lending and disposal state of an item while it is being edited.
struct ItemStatusDraft: Equatable {
    /// `nil` while the item is still owned.
    var disposal: ItemDisposal?
    var disposalDate: Date
    var salePrice: Double?

    var isLent: Bool
    var lentTo: String
    var lentDate: Date
    var hasReturnDate: Bool
    var returnDate: Date

    /// The state of `item`, or of a new item. Dates that are not set start at `now`; a return
    /// date starts two weeks after the item was lent.
    init(item: InventoryItem?, now: Date = .now, calendar: Calendar = .current) {
        disposal = item?.disposal
        disposalDate = item?.disposalDate ?? now
        salePrice = item?.salePrice
        isLent = item?.isLent ?? false
        lentTo = item?.lentTo ?? ""
        lentDate = item?.lentDate ?? now
        hasReturnDate = item?.returnDate != nil
        returnDate = item?.returnDate ?? calendar.date(byAdding: .day, value: 14, to: lentDate) ?? lentDate
    }

    /// Whether the item is lent to a named person; a lent item without a name counts as home.
    var hasBorrower: Bool { isLent && !lentTo.trimmingCharacters(in: .whitespaces).isEmpty }

    /// Writes the state to `item`. An item that is gone is no longer lent to anyone.
    func apply(to item: InventoryItem) {
        item.disposal = disposal
        item.disposalDate = disposal == nil ? nil : disposalDate
        item.salePrice = disposal == .sold ? salePrice : nil

        if disposal == nil, hasBorrower {
            item.lentTo = lentTo.trimmingCharacters(in: .whitespaces)
            item.lentDate = lentDate
            item.returnDate = hasReturnDate ? returnDate : nil
        } else {
            item.markReturned()
        }
    }
}
