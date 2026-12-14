//
//  InventoryGridView.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 09.03.26.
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
import SwiftData

// MARK: - Filter chip

private struct FilterChip: View {
    let label: Text

    /// A chip with a localized title, such as "All Rooms".
    init(_ titleKey: LocalizedStringKey, isSelected: Bool, action: @escaping () -> Void) {
        self.init(label: Text(titleKey), isSelected: isSelected, action: action)
    }

    /// A chip showing user data verbatim, such as a room name.
    init(verbatim title: String, isSelected: Bool, action: @escaping () -> Void) {
        self.init(label: Text(verbatim: title), isSelected: isSelected, action: action)
    }

    private init(label: Text, isSelected: Bool, action: @escaping () -> Void) {
        self.label = label
        self.isSelected = isSelected
        self.action = action
    }
    let isSelected: Bool
    let action: () -> Void

    @Environment(\.theme) private var theme

    var body: some View {
        Button(action: action) {
            label
                .font(.subheadline)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    isSelected ? AnyShapeStyle(.tint) : AnyShapeStyle(.secondary.opacity(0.15)),
                    in: .capsule
                )
                .foregroundStyle(isSelected ? theme.onAccent : .primary)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Filter bar (rooms + owners)

private struct InventoryFilterBar: View {
    let rooms: [Room]
    let owners: [Owner]
    @Binding var selectedRoom: Room?
    @Binding var selectedOwner: Owner?

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            if !rooms.isEmpty {
                ScrollView(.horizontal) {
                    HStack {
                        FilterChip("All Rooms", isSelected: selectedRoom == nil) {
                            selectedRoom = nil
                        }
                        ForEach(rooms) { room in
                            FilterChip(verbatim: room.name, isSelected: selectedRoom == room) {
                                selectedRoom = selectedRoom == room ? nil : room
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 6)
                }
                .scrollIndicators(.hidden)
            }

            if !owners.isEmpty {
                ScrollView(.horizontal) {
                    HStack {
                        FilterChip("All Owners", isSelected: selectedOwner == nil) {
                            selectedOwner = nil
                        }
                        ForEach(owners) { owner in
                            FilterChip(verbatim: owner.name, isSelected: selectedOwner == owner) {
                                selectedOwner = selectedOwner == owner ? nil : owner
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 6)
                }
                .scrollIndicators(.hidden)
            }

            Divider()
        }
        // Horizontal scroll views extend into the safe area along their axis. With an asymmetric
        // safe area (an iPhone Duo or a rotated iPhone, where the status bar or camera sits at the
        // side) the chips would run under it. Clip them to the bar, which respects the safe area.
        .clipped()
    }
}

// MARK: - Item count banner

private struct ItemCountBanner: View {
    let total: Int
    let filtered: Int
    let isFiltered: Bool
    let filteredPrice: Double
    let totalPrice: Double

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    private var currencyCode: String {
        Locale.current.currency?.identifier ?? "USD"
    }

    var body: some View {
        // At accessibility sizes the parts go on separate lines instead of hyphenating mid-word.
        let isStacked = dynamicTypeSize.isAccessibilitySize
        let layout = isStacked
            ? AnyLayout(VStackLayout(alignment: .leading))
            : AnyLayout(HStackLayout())
        layout {
            if isFiltered {
                Text("\(filtered) of ^[\(total) item](inflect: true)")
            } else {
                Text("^[\(total) item](inflect: true)")
            }
            if !isStacked {
                Text("·")
                    .foregroundStyle(.tertiary)
            }
            Text("Overall sum:")
            Text(isFiltered ? filteredPrice : totalPrice, format: .currency(code: currencyCode))
                .monospacedDigit()
                .lineLimit(1)
                .minimumScaleFactor(0.7)
            if !isStacked {
                Spacer()
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .font(.subheadline)
        .foregroundStyle(.secondary)
        .padding(.horizontal)
        .padding(.vertical, 6)
    }
}

// MARK: - Grid view

struct InventoryGridView: View {
    @Query(sort: \InventoryItem.name) private var items: [InventoryItem]
    @Query(sort: \Room.name)          private var rooms: [Room]
    @Query(sort: \Owner.name)         private var owners: [Owner]

    @Environment(\.modelContext) private var modelContext
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Environment(\.theme) private var theme

    @State private var filter = InventoryFilter()
    @State private var showingAddItem = false
    @State private var itemToEdit: InventoryItem?
    @State private var itemToDelete: InventoryItem?

    private var filteredItems: [InventoryItem] { filter.apply(to: items) }

    private var isConfirmingDelete: Binding<Bool> {
        Binding(
            get: { itemToDelete != nil },
            set: { if !$0 { itemToDelete = nil } }
        )
    }

    var body: some View {
        NavigationStack {
            Group {
                if filteredItems.isEmpty {
                    ContentUnavailableView(
                        filter.isActive ? "No Results" : "No Items",
                        systemImage: "list.bullet.rectangle",
                        description: Text(filter.isActive
                            ? "No items match the current filters."
                            : "Tap + to add your first inventory item.")
                    )
                } else {
                    InventoryGroupedGrid(
                        groups: RoomGroup.grouping(filteredItems),
                        onEdit: { itemToEdit = $0 },
                        onDelete: { itemToDelete = $0 }
                    )
                }
            }
            // The filter bar and banner sit in a top inset rather than in a VStack above the grid:
            // that way the grid's ScrollView stays the view the navigation bar follows, so the
            // large title and search field collapse and reappear with it. In a VStack the chips'
            // horizontal scroll views came first and the search field could disappear.
            .safeAreaInset(edge: .top, spacing: 0) {
                VStack(spacing: 0) {
                    if !dynamicTypeSize.isAccessibilitySize && (!rooms.isEmpty || !owners.isEmpty) {
                        InventoryFilterBar(
                            rooms: rooms,
                            owners: owners,
                            selectedRoom: $filter.room,
                            selectedOwner: $filter.owner
                        )
                    }

                    if !items.isEmpty {
                        ItemCountBanner(
                            total: items.count,
                            filtered: filteredItems.count,
                            isFiltered: filter.isActive,
                            filteredPrice: filteredItems.totalPrice,
                            totalPrice: items.totalPrice
                        )
                        Divider()
                    }
                }
                // Only behind the bar itself: by default a background extends into the safe area
                // and would paint over the large title and search field above it.
                .background(theme.background, ignoresSafeAreaEdges: [])
            }
            .navigationTitle("Inventory")
            .themedBackground()
            .searchable(text: $filter.searchText, prompt: "Search items")
            .toolbar {
                if dynamicTypeSize.isAccessibilitySize && (!rooms.isEmpty || !owners.isEmpty) {
                    ToolbarItem(placement: .primaryAction) {
                        InventoryFilterMenu(rooms: rooms, owners: owners, filter: $filter)
                    }
                }
                ToolbarItem(placement: .primaryAction) {
                    Button("Add Item", systemImage: "plus") {
                        showingAddItem = true
                    }
                }
            }
            .navigationDestination(for: InventoryItem.self) { item in
                InventoryDetailView(item: item)
            }
            .sheet(isPresented: $showingAddItem) {
                AddEditInventoryView(item: nil)
                    .presentationSizing(.page)
            }
            .sheet(item: $itemToEdit) { item in
                AddEditInventoryView(item: item)
                    .presentationSizing(.page)
            }
            .confirmationDialog(
                "Delete Item?",
                isPresented: isConfirmingDelete,
                titleVisibility: .visible,
                presenting: itemToDelete
            ) { item in
                Button("Delete \(item.name)", role: .destructive) {
                    modelContext.delete(item)
                }
            } message: { _ in
                Text("This item, its photo and its document will be deleted. This cannot be undone.")
            }
        }
    }
}

#Preview {
    InventoryGridView()
        .modelContainer(.previewWithSampleData)
}
