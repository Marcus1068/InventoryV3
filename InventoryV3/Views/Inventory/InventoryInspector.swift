//
//  InventoryInspector.swift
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

/// The inspector next to the inventory table: the details of the one selected item.
struct InventoryInspector: View {
    let selectedItems: [InventoryItem]

    var body: some View {
        // A stack of its own keeps the item's title and Edit button inside the inspector.
        NavigationStack {
            if let item = selectedItems.first, selectedItems.count == 1 {
                InventoryDetailView(item: item)
            } else if selectedItems.isEmpty {
                ContentUnavailableView(
                    "No Item Selected",
                    systemImage: "sidebar.right",
                    description: Text("Select an item to see its details.")
                )
            } else {
                ContentUnavailableView(
                    "^[\(selectedItems.count) item](inflect: true) selected",
                    systemImage: "square.stack"
                )
            }
        }
    }
}
