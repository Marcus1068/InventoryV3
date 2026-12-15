//
//  InventoryTableColumns.swift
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

import SwiftUI

/// The sortable columns of the inventory table. Double-clicking any cell opens the item
/// in its own window on the Mac. Columns are hidden from View > Columns; each has a stable
/// customization id, as the saved layout refers to it.
struct InventoryTableColumns: TableColumnContent {
    typealias TableRowValue = InventoryItem
    typealias TableColumnSortComparator = KeyPathComparator<InventoryItem>

    @TableColumnBuilder<InventoryItem, KeyPathComparator<InventoryItem>>
    var tableColumnBody: some TableColumnContent<InventoryItem, KeyPathComparator<InventoryItem>> {
        TableColumn("Name", value: \.name, comparator: .localizedStandard) { item in
            InventoryTableNameCell(item: item)
                .opensItemWindowOnDoubleClick(item.id)
        }
        .width(min: 160, ideal: 220)
        .customizationID("name")
        // The name identifies the row, so it cannot be hidden.
        .disabledCustomizationBehavior(.visibility)
        TableColumn("Room", value: \.roomName, comparator: .localizedStandard) { item in
            Text(verbatim: item.roomName)
                .opensItemWindowOnDoubleClick(item.id)
        }
        .customizationID(InventoryTableColumn.room.rawValue)
        TableColumn("Brand", value: \.brandName, comparator: .localizedStandard) { item in
            Text(verbatim: item.brandName)
                .opensItemWindowOnDoubleClick(item.id)
        }
        .customizationID(InventoryTableColumn.brand.rawValue)
        TableColumn("Category", value: \.categoryName, comparator: .localizedStandard) { item in
            Text(verbatim: item.categoryName)
                .opensItemWindowOnDoubleClick(item.id)
        }
        .customizationID(InventoryTableColumn.category.rawValue)
        TableColumn("Owner", value: \.ownerName, comparator: .localizedStandard) { item in
            Text(verbatim: item.ownerName)
                .opensItemWindowOnDoubleClick(item.id)
        }
        .customizationID(InventoryTableColumn.owner.rawValue)
        TableColumn("Price", value: \.price) { item in
            Text(item.price, format: .currency(code: InventoryItemPresentation.currencyCode))
                .monospacedDigit()
                .opensItemWindowOnDoubleClick(item.id)
        }
        .customizationID(InventoryTableColumn.price.rawValue)
        TableColumn("Purchased", value: \.purchaseDateSortKey) { item in
            Group {
                if let purchaseDate = item.purchaseDate {
                    Text(purchaseDate, format: .dateTime.day().month().year())
                } else {
                    Text(verbatim: "")
                }
            }
            .opensItemWindowOnDoubleClick(item.id)
        }
        .customizationID(InventoryTableColumn.purchased.rawValue)
        TableColumn("Added", value: \.dateAdded) { item in
            Text(item.dateAdded, format: .dateTime.day().month().year())
                .opensItemWindowOnDoubleClick(item.id)
        }
        .customizationID(InventoryTableColumn.added.rawValue)
        TableColumn("Warranty Until", value: \.warrantyEndSortKey) { item in
            Group {
                if let warrantyEnd = item.warrantyEnd {
                    Text(warrantyEnd, format: .dateTime.day().month().year())
                } else {
                    Text(verbatim: "")
                }
            }
            .opensItemWindowOnDoubleClick(item.id)
        }
        .customizationID(InventoryTableColumn.warrantyUntil.rawValue)
    }
}
