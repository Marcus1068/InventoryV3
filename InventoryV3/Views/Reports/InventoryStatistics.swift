//
//  InventoryStatistics.swift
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

/// Totals of the inventory for the statistics report.
struct InventoryStatistics {
    /// The items bought in one year.
    struct YearTotal: Identifiable {
        let year: Int
        let count: Int
        let value: Double

        var id: Int { year }
    }

    let itemCount: Int
    let totalValue: Double
    /// The average price of the items with a price.
    let averagePrice: Double
    /// The most valuable items, the most valuable first.
    let mostValuable: [InventoryItem]
    /// Items per year of purchase, the earliest first. Items without a purchase date count
    /// in the year they were added.
    let purchasesPerYear: [YearTotal]

    /// The items counted: those still owned.
    let items: [InventoryItem]

    /// Only items still owned are counted.
    init(items: [InventoryItem], topCount: Int = 10, calendar: Calendar = .current) {
        let items = items.inStock
        self.items = items
        itemCount = items.count
        totalValue = items.totalPrice
        let priced = items.filter { $0.price > 0 }
        // Per piece, so six chairs count as six prices, not one.
        averagePrice = priced.isEmpty ? 0 : priced.totalPrice / Double(priced.totalPieces)
        mostValuable = Array(priced.sorted { $0.totalValue > $1.totalValue }.prefix(topCount))
        purchasesPerYear = Dictionary(grouping: items) { calendar.component(.year, from: $0.warrantyStart) }
            .map { YearTotal(year: $0.key, count: $0.value.count, value: $0.value.totalPrice) }
            .sorted { $0.year < $1.year }
    }

    /// The groups by `grouping`, the most valuable first.
    func groups(by grouping: ReportGrouping) -> [ReportGroup] {
        ReportGroup.grouping(items, by: grouping).sorted { $0.totalPrice > $1.totalPrice }
    }
}
