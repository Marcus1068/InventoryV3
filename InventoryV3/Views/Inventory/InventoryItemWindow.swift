//
//  InventoryItemWindow.swift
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

/// One item on its own: in a window, opened by double-clicking it in the inventory, or in a
/// sheet, opened from Spotlight on iPhone and iPad, which `onDone` closes.
struct InventoryItemWindow: View {
    @Query private var matches: [InventoryItem]
    private let onDone: (() -> Void)?

    init(itemID: InventoryItem.ID?, onDone: (() -> Void)? = nil) {
        self.onDone = onDone
        // A restored window without an id matches nothing and shows the placeholder.
        let id = itemID ?? UUID()
        _matches = Query(filter: #Predicate<InventoryItem> { $0.id == id })
    }

    var body: some View {
        NavigationStack {
            Group {
                if let item = matches.first {
                    InventoryDetailView(item: item)
                } else {
                    ContentUnavailableView(
                        "Item Not Found",
                        systemImage: "questionmark.square.dashed",
                        description: Text("The item may have been deleted.")
                    )
                }
            }
            .toolbar {
                if let onDone {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Done", action: onDone)
                    }
                }
            }
        }
    }
}
