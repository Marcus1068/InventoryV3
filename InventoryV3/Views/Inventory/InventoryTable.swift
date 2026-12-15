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
/// On the Mac, double-click opens an item in its own window. The table selects one row:
/// under Mac Catalyst and on iPad a SwiftUI table selects several only in edit mode, and even
/// then it kept a single row on the Mac.
struct InventoryTable: View {
    let items: [InventoryItem]
    @Binding var selection: InventoryItem.ID?
    let onEdit: (InventoryItem) -> Void
    let onDelete: (InventoryItem) -> Void

    @Environment(\.openWindow) private var openWindow
    @State private var sortOrder = [KeyPathComparator(\InventoryItem.name, comparator: .localizedStandard)]
    /// Holds the hidden columns, which View > Columns changes.
    @Environment(WindowCommandCenter.self) private var commands: WindowCommandCenter?
    @State private var fallbackCommands = WindowCommandCenter()
    // App-wide, like the Finder's column choice, so new windows and relaunches keep it.
    @AppStorage("inventoryTableColumns") private var storedColumns: Data?

    private var center: WindowCommandCenter { commands ?? fallbackCommands }

    private var columnCustomization: Binding<TableColumnCustomization<InventoryItem>> {
        Binding(
            get: { center.tableColumns },
            set: { center.tableColumns = $0 }
        )
    }

    var body: some View {
        Table(
            of: InventoryItem.self,
            selection: $selection,
            sortOrder: $sortOrder,
            columnCustomization: columnCustomization
        ) {
            InventoryTableColumns()
        } rows: {
            ForEach(items.sorted(using: sortOrder)) { item in
                // Drag a row onto a room in the sidebar to move the item there.
                TableRow(item)
                    .draggable(InventoryItemsTransfer([item]))
            }
        }
        .contextMenu(forSelectionType: InventoryItem.ID.self) { ids in
            if let item = items.first(where: { ids.contains($0.id) }) {
                Button("Open in New Window", systemImage: "macwindow") {
                    openWindow(value: item.id)
                }
                Divider()
                InventoryItemContextMenu(item: item, onEdit: onEdit, onDelete: onDelete)
            }
        }
        .onAppear {
            if let restored = TableColumnCustomization<InventoryItem>(storageData: storedColumns) {
                center.tableColumns = restored
            }
            center.isTableVisible = true
        }
        .onDisappear {
            center.isTableVisible = false
        }
        .onChange(of: center.tableColumns) { _, customization in
            storedColumns = customization.storageData
        }
    }
}
