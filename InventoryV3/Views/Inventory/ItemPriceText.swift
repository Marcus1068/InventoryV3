//
//  ItemPriceText.swift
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

/// Price texts for items that may stand for several pieces.
enum ItemPriceText {
    /// "€89.00" for one piece, "6 × €89.00" for several.
    static func priceLabel(
        _ price: Double,
        quantity: Int,
        currencyCode: String = InventoryItemPresentation.currencyCode
    ) -> String {
        let unit = price.formatted(.currency(code: currencyCode))
        return quantity > 1 ? "\(quantity.formatted()) × \(unit)" : unit
    }

    /// "€89.00" for one piece, "6 × €89.00 = €534.00" for several: the value with how it adds up.
    static func valueLabel(
        _ price: Double,
        quantity: Int,
        currencyCode: String = InventoryItemPresentation.currencyCode
    ) -> String {
        guard quantity > 1 else { return price.formatted(.currency(code: currencyCode)) }
        let total = (price * Double(quantity)).formatted(.currency(code: currencyCode))
        return "\(priceLabel(price, quantity: quantity, currencyCode: currencyCode)) = \(total)"
    }

    /// `valueLabel` for `item`.
    static func valueLabel(for item: InventoryItem) -> String {
        valueLabel(item.price, quantity: item.pieces)
    }
}
