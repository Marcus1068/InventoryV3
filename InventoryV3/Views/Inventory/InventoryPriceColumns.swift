//
//  InventoryPriceColumns.swift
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

import SwiftUI

/// The price, quantity and value columns of the inventory table, kept apart because a column
/// builder takes at most ten columns.
struct InventoryPriceColumns: @MainActor TableColumnContent {
    typealias TableRowValue = InventoryItem
    typealias TableColumnSortComparator = KeyPathComparator<InventoryItem>

    @TableColumnBuilder<InventoryItem, KeyPathComparator<InventoryItem>>
    var tableColumnBody: some TableColumnContent<InventoryItem, KeyPathComparator<InventoryItem>> {
        TableColumn("Price", value: \.price) { item in
            Text(item.price, format: .currency(code: InventoryItemPresentation.currencyCode))
                .monospacedDigit()
                .opensItemWindowOnDoubleClick(item.id)
        }
        .customizationID(InventoryTableColumn.price.rawValue)
        TableColumn("Quantity", value: \.pieces) { item in
            Text(item.pieces, format: .number)
                .monospacedDigit()
                .opensItemWindowOnDoubleClick(item.id)
        }
        .customizationID(InventoryTableColumn.quantity.rawValue)
        TableColumn("Value", value: \.totalValue) { item in
            Text(item.totalValue, format: .currency(code: InventoryItemPresentation.currencyCode))
                .monospacedDigit()
                .opensItemWindowOnDoubleClick(item.id)
        }
        .customizationID(InventoryTableColumn.value.rawValue)
    }
}
