//
//  WidgetSnapshot.swift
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

/// What the widget shows, written by the app whenever the inventory changes. The widget
/// cannot open the iCloud database itself, so the app hands it this summary instead.
nonisolated struct WidgetSnapshot: Codable, Equatable, Sendable {
    /// One item in a list of the widget.
    struct Entry: Codable, Equatable, Sendable, Identifiable {
        var id: UUID
        var name: String
        /// When the warranty ends, or when the item was lent.
        var date: Date?
        /// To whom the item is lent; empty for warranties.
        var person: String = ""
    }

    /// Purchase price times quantity of every item in stock.
    var totalValue: Double
    var currencyCode: String
    var itemCount: Int
    var roomCount: Int
    /// Warranties that end in the coming weeks, soonest first.
    var expiringWarranties: [Entry]
    /// Items lent to someone, longest lent first.
    var lentItems: [Entry]
    var updated: Date

    /// The total value as the widget shows it: in the currency, without cents.
    var totalValueFormat: FloatingPointFormatStyle<Double>.Currency {
        .currency(code: currencyCode).precision(.fractionLength(0))
    }

    static let empty = WidgetSnapshot(
        totalValue: 0,
        currencyCode: Locale.current.currency?.identifier ?? "EUR",
        itemCount: 0,
        roomCount: 0,
        expiringWarranties: [],
        lentItems: [],
        updated: .now
    )

    /// For the widget gallery.
    static let preview = WidgetSnapshot(
        totalValue: 18_450,
        currencyCode: Locale.current.currency?.identifier ?? "EUR",
        itemCount: 52,
        roomCount: 8,
        expiringWarranties: [
            Entry(id: UUID(), name: "Espresso Machine", date: .now.addingTimeInterval(86_400 * 9)),
            Entry(id: UUID(), name: "Robot Vacuum", date: .now.addingTimeInterval(86_400 * 23))
        ],
        lentItems: [
            Entry(id: UUID(), name: "Drill", date: .now.addingTimeInterval(-86_400 * 12), person: "Anna")
        ],
        updated: .now
    )
}
