//
//  InventoryItemPresentation.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 14.12.26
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

/// What an inventory tile shows for an item, derived from the model so it can be tested
/// without rendering a view.
struct InventoryItemPresentation {
    let title: String
    /// Brand and category, e.g. "Apple · Electronics"; `nil` when neither is set.
    let subtitle: String?
    /// Brand and category as separate lines, for when `subtitle` does not fit on one line.
    let subtitleParts: [String]
    /// The brand alone (or the category if there is no brand), for when `subtitle` does not fit.
    let shortSubtitle: String?
    /// The price of one piece; `nil` when the item has no price.
    let price: Double?
    /// How many pieces the item stands for, at least 1.
    let quantity: Int
    /// End of the warranty; `nil` when the item has none.
    let warrantyEnd: Date?
    let hasDocument: Bool
    /// Who the item is lent to; `nil` when it is at home.
    let lentTo: String?
    /// Why the item is gone; `nil` while it is owned.
    let disposal: ItemDisposal?
    let placeholderSymbol: String
    /// Key that picks the placeholder colour (the category name).
    let placeholderColorKey: String
    /// The colour chosen for the category, which wins over the one from the key.
    let placeholderColorName: String?

    static var currencyCode: String { Locale.current.currency?.identifier ?? "USD" }

    init(item: InventoryItem) {
        title = item.name.isEmpty ? String(localized: "Unnamed") : item.name
        let parts = [item.brand?.name, item.category?.name]
            .compactMap { $0 }
            .filter { !$0.isEmpty }
        subtitle = parts.isEmpty ? nil : parts.joined(separator: " · ")
        shortSubtitle = parts.first
        subtitleParts = parts
        price = item.price > 0 ? item.price : nil
        quantity = item.pieces
        warrantyEnd = item.warrantyEnd
        hasDocument = item.hasAnyDocument
        lentTo = item.isLent ? item.lentTo : nil
        disposal = item.disposal
        placeholderSymbol = item.category?.displaySymbolName ?? "shippingbox"
        placeholderColorKey = item.category?.name ?? ""
        placeholderColorName = item.category?.symbolColor
    }

    /// Whether the warranty is still running at `date`.
    func hasActiveWarranty(at date: Date = .now) -> Bool {
        guard let warrantyEnd else { return false }
        return warrantyEnd > date
    }

    /// One sentence for VoiceOver, e.g. "MacBook Pro, Apple · Electronics, €2,499.00, under warranty".
    func accessibilityLabel(at date: Date = .now) -> String {
        var parts = [title]
        if let subtitle { parts.append(subtitle) }
        if quantity > 1 { parts.append(String(localized: "\(quantity) pieces")) }
        if let price { parts.append(ItemPriceText.priceLabel(price, quantity: quantity)) }
        if hasActiveWarranty(at: date) { parts.append(String(localized: "under warranty")) }
        if hasDocument { parts.append(String(localized: "document attached")) }
        if let lentTo { parts.append(String(localized: "lent to \(lentTo)")) }
        if let disposal { parts.append(String(localized: disposal.title)) }
        return parts.joined(separator: ", ")
    }
}
