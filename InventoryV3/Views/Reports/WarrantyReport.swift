//
//  WarrantyReport.swift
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

/// The items with a warranty, split by when it ends.
struct WarrantyReport {
    /// How far ahead "ending soon" looks.
    enum Horizon: Int, CaseIterable, Identifiable {
        case threeMonths = 3
        case sixMonths = 6
        case twelveMonths = 12

        var id: Self { self }
        var months: Int { rawValue }
    }

    /// Warranty ends within the horizon; the soonest first.
    let endingSoon: [InventoryItem]
    /// Warranty runs beyond the horizon; the soonest first.
    let running: [InventoryItem]
    /// Warranty has ended; the most recent first.
    let ended: [InventoryItem]

    /// All items in the report.
    var items: [InventoryItem] { endingSoon + running + ended }

    init(items: [InventoryItem], horizon: Horizon, now: Date = .now, calendar: Calendar = .current) {
        let limit = calendar.date(byAdding: .month, value: horizon.months, to: now) ?? now
        // Items that are gone need no warranty any more.
        let withWarranty = items.inStock
            .compactMap { item in item.warrantyEnd.map { (item: item, end: $0) } }
            .sorted { $0.end < $1.end }
        endingSoon = withWarranty.filter { $0.end > now && $0.end <= limit }.map(\.item)
        running = withWarranty.filter { $0.end > limit }.map(\.item)
        ended = withWarranty.filter { $0.end <= now }.reversed().map(\.item)
    }

    /// "Until 15.01.2027" or "Ended 15.01.2025", or nil for an item without a warranty.
    static func endNote(for item: InventoryItem, now: Date = .now) -> String? {
        guard let end = item.warrantyEnd else { return nil }
        let date = end.formatted(date: .numeric, time: .omitted)
        return end > now ? String(localized: "Until \(date)") : String(localized: "Ended \(date)")
    }
}
