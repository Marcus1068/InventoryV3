//
//  AppSidebar.swift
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

/// The app sidebar: all items and one entry per room, the Manage lists, and the other sections.
struct AppSidebar: View {
    @Binding var selection: SidebarDestination?

    @Query(sort: \Room.name) private var rooms: [Room]
    @Query private var items: [InventoryItem]
    @Environment(\.modelContext) private var modelContext

    var body: some View {
        List(selection: $selection) {
            Section("Inventory") {
                Label("All Items", systemImage: "list.bullet.rectangle")
                    .badge(items.inStock.count)
                    .tag(SidebarDestination.allItems)
                ForEach(rooms) { room in
                    Label {
                        Text(verbatim: room.name)
                    } icon: {
                        Image(systemName: room.displaySymbolName)
                            .foregroundStyle(
                                SymbolColor.color(named: room.symbolColor).map { AnyShapeStyle($0) }
                                    ?? AnyShapeStyle(.tint)
                            )
                    }
                    .badge(room.items?.inStock.count ?? 0)
                    .tag(SidebarDestination.room(room.persistentModelID))
                    // Items dragged from the inventory move to this room.
                    .dropDestination(for: InventoryItemsTransfer.self) { transfers, _ in
                        InventoryItem.move(transfers.flatMap(\.itemIDs), to: room, in: modelContext)
                    }
                }
            }

            Section("Manage") {
                ForEach(ManageDestination.allCases) { destination in
                    Label {
                        Text(destination.title)
                    } icon: {
                        Image(systemName: destination.symbolName)
                    }
                    .tag(SidebarDestination.manage(destination))
                }
            }

            Section("More") {
                Label("Reports", systemImage: "chart.bar")
                    .tag(SidebarDestination.reports)
                Label("Export & Import", systemImage: "tablecells")
                    .tag(SidebarDestination.dataTransfer)
                // On the Mac, settings open in a window of their own (Command-comma).
                #if !targetEnvironment(macCatalyst)
                Label("Settings", systemImage: "gear")
                    .tag(SidebarDestination.settings)
                #endif
            }
        }
        .themedBackground()
    }
}

#Preview {
    NavigationSplitView {
        AppSidebar(selection: .constant(.allItems))
    } detail: {
        Text(verbatim: "Detail")
    }
    .modelContainer(.previewWithSampleData)
}
