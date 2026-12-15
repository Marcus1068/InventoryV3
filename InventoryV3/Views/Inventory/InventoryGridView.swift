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

// MARK: - Grid view

struct InventoryGridView: View {
    /// The room picked in the app sidebar, or nil for all items.
    let scopeRoom: Room?
    /// Whether the view is shown next to the app sidebar (iPad, Mac). The sidebar then picks
    /// the room, the item count moves into the subtitle, and a table layout is offered.
    let usesSidebar: Bool

    @Query(sort: \InventoryItem.name) private var items: [InventoryItem]
    @Query(sort: \Room.name)          private var rooms: [Room]
    @Query(sort: \Owner.name)         private var owners: [Owner]

    @Environment(\.modelContext) private var modelContext
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Environment(\.theme) private var theme

    /// The window-wide inspector; only present next to the app sidebar.
    @Environment(InventoryInspection.self) private var inspection: InventoryInspection?
    /// The menu bar's link to this window.
    @Environment(WindowCommandCenter.self) private var commands: WindowCommandCenter?

    @SceneStorage("inventoryLayout") private var layoutMode = InventoryLayoutMode.grid

    @State private var filter = InventoryFilter()
    @State private var selection: InventoryItem.ID?
    @State private var showingAddItem = false
    @State private var itemToEdit: InventoryItem?
    @State private var itemToDelete: InventoryItem?
    @FocusState private var isSearchFocused: Bool

    init(room: Room? = nil, usesSidebar: Bool = false) {
        scopeRoom = room
        self.usesSidebar = usesSidebar
    }

    /// The items of the sidebar room, or all items, including those lent out or gone.
    private var roomItems: [InventoryItem] {
        guard let scopeRoom else { return items }
        return items.filter { $0.room == scopeRoom }
    }

    /// The items of the sidebar room that are still owned; these make up the count and total.
    private var scopeItems: [InventoryItem] { roomItems.inStock }

    private var filteredItems: [InventoryItem] { filter.apply(to: roomItems) }

    private var showsScopes: Bool { InventoryScope.isOffered(for: items, current: filter.scope) }

    private var showsFilters: Bool { !filterRooms.isEmpty || !owners.isEmpty || showsScopes }

    private var showsTable: Bool { usesSidebar && layoutMode == .list }

    /// On the Mac a click on a tile selects it for the inspector, as in the Finder;
    /// on iPad a tap opens the item.
    private var selectsInGrid: Bool {
        #if targetEnvironment(macCatalyst)
        usesSidebar
        #else
        false
        #endif
    }

    /// Whether the selection is shown in the inspector next to the sidebar.
    private var showsInspector: Bool { showsTable || selectsInGrid }

    /// With the sidebar, rooms are picked there instead of in the filter bar.
    private var filterRooms: [Room] { usesSidebar ? [] : rooms }

    private var selectedItems: [InventoryItem] {
        filteredItems.filter { $0.id == selection }
    }

    private var isConfirmingDelete: Binding<Bool> {
        Binding(
            get: { itemToDelete != nil },
            set: { if !$0 { itemToDelete = nil } }
        )
    }

    private var title: Text {
        if let scopeRoom {
            Text(verbatim: scopeRoom.name)
        } else {
            Text("Inventory")
        }
    }

    /// "12 items · €4,380.00", or "3 of 12 items · …" while searching or filtering.
    private var summary: AttributedString {
        let sum = filteredItems.totalPrice.formatted(.currency(code: InventoryItemPresentation.currencyCode))
        if filter.isActive {
            return AttributedString(
                localized: "\(filteredItems.count) of ^[\(scopeItems.count) item](inflect: true) · \(sum)"
            )
        }
        return AttributedString(localized: "^[\(scopeItems.count) item](inflect: true) · \(sum)")
    }

    /// The summary next to the sidebar: below the title on iPad, in a status bar on the Mac,
    /// where the subtitle is not shown. On iPhone the banner below the filters shows it.
    private var subtitle: AttributedString {
        #if targetEnvironment(macCatalyst)
        AttributedString()
        #else
        usesSidebar ? summary : AttributedString()
        #endif
    }

    private var showsStatusBar: Bool {
        #if targetEnvironment(macCatalyst)
        usesSidebar && !items.isEmpty
        #else
        false
        #endif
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
                } else if showsTable {
                    InventoryTable(
                        items: filteredItems,
                        selection: $selection,
                        onEdit: { itemToEdit = $0 },
                        onDelete: { itemToDelete = $0 }
                    )
                } else {
                    InventoryGroupedGrid(
                        groups: RoomGroup.grouping(filteredItems),
                        selectsInPlace: selectsInGrid,
                        selection: $selection,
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
                    if !dynamicTypeSize.isAccessibilitySize && showsFilters {
                        InventoryFilterBar(
                            rooms: filterRooms,
                            owners: owners,
                            selectedRoom: $filter.room,
                            selectedOwner: $filter.owner,
                            showsScopes: showsScopes,
                            scope: $filter.scope
                        )
                    }

                    if !usesSidebar && !items.isEmpty {
                        InventoryItemCountBanner(
                            total: items.inStock.count,
                            filtered: filteredItems.count,
                            isFiltered: filter.isActive,
                            filteredPrice: filteredItems.totalPrice,
                            totalPrice: items.inStock.totalPrice
                        )
                        Divider()
                    }
                }
                // Only behind the bar itself: by default a background extends into the safe area
                // and would paint over the large title and search field above it.
                .background(theme.background, ignoresSafeAreaEdges: [])
            }
            .navigationTitle(title)
            // Only next to the sidebar; on iPhone the banner below the filters shows the same.
            .navigationSubtitle(Text(subtitle))
            .safeAreaInset(edge: .bottom, spacing: 0) {
                if showsStatusBar {
                    InventoryStatusBar(summary: summary)
                }
            }
            .themedBackground()
            .searchable(text: $filter.searchText, prompt: "Search items")
            .searchFocused($isSearchFocused)
            .toolbar {
                if dynamicTypeSize.isAccessibilitySize && showsFilters {
                    ToolbarItem(placement: .primaryAction) {
                        InventoryFilterMenu(
                            rooms: filterRooms,
                            owners: owners,
                            filter: $filter,
                            showsScopes: showsScopes
                        )
                    }
                }
                if usesSidebar {
                    ToolbarItem(placement: .primaryAction) {
                        InventoryLayoutPicker(layoutMode: $layoutMode)
                    }
                }
                ToolbarItem(placement: .primaryAction) {
                    Button("Add Item", systemImage: "plus") {
                        showingAddItem = true
                    }
                }
                if showsInspector {
                    ToolbarItem(placement: .primaryAction) {
                        Button("Inspector", systemImage: "sidebar.right") {
                            inspection?.isShown.toggle()
                        }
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
                    if selection == item.id {
                        selection = nil
                    }
                    modelContext.delete(item)
                }
            } message: { _ in
                Text("This item, its photo and its document will be deleted. This cannot be undone.")
            }
        }
        .onAppear {
            updateWindowState()
            handlePendingCommand()
        }
        .onChange(of: selection) { updateWindowState() }
        .onChange(of: showsInspector) { updateWindowState() }
        .onChange(of: filteredItems) { updateWindowState() }
        .onChange(of: commands?.pendingCommand) { handlePendingCommand() }
        .onDisappear {
            inspection?.isAvailable = false
            inspection?.selectedItems = []
            commands?.isInventoryVisible = false
            commands?.layoutMode = nil
            commands?.selectedItem = nil
        }
    }

    /// Hands the selection to the window-wide inspector and the menu bar.
    private func updateWindowState() {
        let shownSelection = showsInspector ? selectedItems : []
        inspection?.isAvailable = showsInspector
        inspection?.selectedItems = shownSelection
        commands?.isInventoryVisible = true
        commands?.layoutMode = usesSidebar ? layoutMode : nil
        commands?.selectedItem = shownSelection.first
    }

    /// Carries out a menu command meant for the inventory.
    private func handlePendingCommand() {
        guard let command = commands?.take(where: { Self.handles($0) }) else { return }
        switch command {
        case .addItem:
            showingAddItem = true
        case .editItem:
            itemToEdit = selectedItems.first
        case .duplicateItem:
            // Selects the copy, as the Finder does.
            if let copy = selectedItems.first?.duplicate(in: modelContext) {
                selection = copy.id
            }
        case .deleteItem:
            itemToDelete = selectedItems.first
        case .setLayout(let mode):
            layoutMode = mode
            updateWindowState()
        case .focusSearch:
            isSearchFocused = true
        default:
            break
        }
    }

    /// The menu commands the inventory carries out itself.
    private static func handles(_ command: WindowCommand) -> Bool {
        switch command {
        case .addItem, .editItem, .duplicateItem, .deleteItem, .setLayout, .focusSearch: true
        default: false
        }
    }
}

#Preview {
    InventoryGridView()
        .modelContainer(.previewWithSampleData)
}
