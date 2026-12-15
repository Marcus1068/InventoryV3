//
//  InventoryGroupedGrid.swift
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

import SwiftUI

/// The scrolling inventory: one pinned section per room, each with a grid of tiles.
/// Columns widen with the text size; at accessibility sizes there is a single column of rows.
/// Tapping a tile opens the item, or, with `selectsInPlace`, selects it for the inspector.
/// Tiles can be dragged onto a room in the sidebar.
struct InventoryGroupedGrid: View {
    let groups: [RoomGroup]
    let selectsInPlace: Bool
    @Binding var selection: InventoryItem.ID?
    let onEdit: (InventoryItem) -> Void
    let onDelete: (InventoryItem) -> Void

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @ScaledMetric(relativeTo: .body) private var minimumCardWidth: CGFloat = 160

    private var columns: [GridItem] {
        dynamicTypeSize.isAccessibilitySize
            ? [GridItem(.flexible())]
            : [GridItem(.adaptive(minimum: minimumCardWidth), spacing: 12)]
    }

    var body: some View {
        ScrollView {
            LazyVStack(pinnedViews: .sectionHeaders) {
                ForEach(groups) { group in
                    Section {
                        LazyVGrid(columns: columns, spacing: 12) {
                            ForEach(group.items) { item in
                                Group {
                                    if selectsInPlace {
                                        InventorySelectableTile(
                                            item: item,
                                            isSelected: selection == item.id,
                                            onSelect: { selection = item.id }
                                        )
                                    } else {
                                        NavigationLink(value: item) {
                                            InventoryGridItemView(item: item)
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }
                                .draggable(InventoryItemsTransfer([item]))
                                .contextMenu {
                                    InventoryItemContextMenu(item: item, onEdit: onEdit, onDelete: onDelete)
                                }
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 8)
                    } header: {
                        InventoryRoomSectionHeader(room: group.room, itemCount: group.items.count)
                    }
                }
            }
            .padding(.bottom)
        }
    }
}
