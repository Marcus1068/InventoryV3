//
//  InventoryTable.swift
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

import SwiftData
import SwiftUI

/// The inventory as a table with sortable columns, for regular width.
/// On the Mac, double-click opens an item in its own window.
struct InventoryTable: View {
    let items: [InventoryItem]
    /// One selected row. Multiple selection comes with the Mac selection work; on iOS a set
    /// selection only works in edit mode.
    @Binding var selection: InventoryItem.ID?
    let onEdit: (InventoryItem) -> Void
    let onDelete: (InventoryItem) -> Void

    @Environment(\.openWindow) private var openWindow
    @State private var sortOrder = [KeyPathComparator(\InventoryItem.name, comparator: .localizedStandard)]

    var body: some View {
        Table(items.sorted(using: sortOrder), selection: $selection, sortOrder: $sortOrder) {
            TableColumn("Name", value: \.name, comparator: .localizedStandard) { item in
                InventoryTableNameCell(item: item)
                    .opensItemWindowOnDoubleClick(item.id)
            }
            .width(min: 160, ideal: 220)
            TableColumn("Room", value: \.roomName, comparator: .localizedStandard) { item in
                Text(verbatim: item.roomName)
                    .opensItemWindowOnDoubleClick(item.id)
            }
            TableColumn("Brand", value: \.brandName, comparator: .localizedStandard) { item in
                Text(verbatim: item.brandName)
                    .opensItemWindowOnDoubleClick(item.id)
            }
            TableColumn("Category", value: \.categoryName, comparator: .localizedStandard) { item in
                Text(verbatim: item.categoryName)
                    .opensItemWindowOnDoubleClick(item.id)
            }
            TableColumn("Owner", value: \.ownerName, comparator: .localizedStandard) { item in
                Text(verbatim: item.ownerName)
                    .opensItemWindowOnDoubleClick(item.id)
            }
            TableColumn("Price", value: \.price) { item in
                Text(item.price, format: .currency(code: InventoryItemPresentation.currencyCode))
                    .monospacedDigit()
                    .opensItemWindowOnDoubleClick(item.id)
            }
            TableColumn("Added", value: \.dateAdded) { item in
                Text(item.dateAdded, format: .dateTime.day().month().year())
                    .opensItemWindowOnDoubleClick(item.id)
            }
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
        }
        .contextMenu(
            forSelectionType: InventoryItem.ID.self,
            menu: { ids in
                if ids.count == 1, let item = item(for: ids.first) {
                    Button("Open in New Window", systemImage: "macwindow") {
                        openWindow(value: item.id)
                    }
                    Divider()
                    InventoryItemContextMenu(item: item, onEdit: onEdit, onDelete: onDelete)
                }
            }
        )
    }

    private func item(for id: InventoryItem.ID?) -> InventoryItem? {
        items.first { $0.id == id }
    }
}
