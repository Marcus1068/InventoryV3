//
//  WidgetSnapshot+Inventory.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 16.12.26.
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

extension WidgetSnapshot {
    /// How far ahead the widget looks for warranties that end.
    static let warrantyHorizonDays = 60
    /// How many entries a list of the widget keeps; the large widget shows the most.
    static let entryLimit = 5

    /// The summary of `items`, leaving out what was sold, given away or thrown away.
    init(
        items: [InventoryItem],
        roomCount: Int,
        currencyCode: String,
        now: Date = .now,
        calendar: Calendar = .current
    ) {
        let inStock = items.inStock
        let start = calendar.startOfDay(for: now)
        let horizon = calendar.date(byAdding: .day, value: Self.warrantyHorizonDays, to: start) ?? start
        let warranties = inStock
            .compactMap { item -> Entry? in
                guard let end = item.warrantyEnd, end >= start, end <= horizon else { return nil }
                return Entry(id: item.id, name: item.name, date: end)
            }
            .sorted { ($0.date ?? .distantFuture) < ($1.date ?? .distantFuture) }
        let lent = inStock
            .filter(\.isLent)
            .map { Entry(id: $0.id, name: $0.name, date: $0.lentDate, person: $0.lentTo) }
            .sorted { ($0.date ?? .distantFuture) < ($1.date ?? .distantFuture) }
        self.init(
            totalValue: inStock.totalPrice,
            currencyCode: currencyCode,
            itemCount: inStock.count,
            roomCount: roomCount,
            expiringWarranties: Array(warranties.prefix(Self.entryLimit)),
            lentItems: Array(lent.prefix(Self.entryLimit)),
            updated: now
        )
    }
}
