//
//  ManagedCollectionDetailView.swift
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

/// A room, brand, category or owner with its figures and its items as cards.
/// Edit and Delete are in the toolbar; items open their detail page or are edited in place.
struct ManagedCollectionDetailView<Model: ManagedCollection, Editor: View>: View {
    let model: Model
    @ViewBuilder let editor: (Model?) -> Editor

    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @Environment(UndoNotice.self) private var undoNotice: UndoNotice?
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @ScaledMetric(relativeTo: .body) private var minimumCardWidth: CGFloat = 160

    @State private var showingEditor = false
    @State private var modelToDelete: Model?
    @State private var itemToEdit: InventoryItem?
    @State private var itemToDelete: InventoryItem?

    var body: some View {
        // Right after Delete the page is still on screen while it is dismissed: show nothing then.
        let isGone = model.isDeleted || model.modelContext == nil
        let items = isGone ? [] : (model.items ?? []).sorted(using: SortDescriptor(\.name))
        let isConfirmingItemDelete = Binding(
            get: { itemToDelete != nil },
            set: { if !$0 { itemToDelete = nil } }
        )
        ScrollView {
            if !isGone {
                VStack(spacing: 16) {
                    ManagedCollectionHeader(model: model, summary: ManagedCollectionSummary(items: items))

                    if items.isEmpty {
                        ContentUnavailableView(
                            "No Items",
                            systemImage: model.displaySymbolName,
                            description: Text("Items you assign here appear on this page.")
                        )
                    } else {
                        LazyVGrid(
                            columns: .tiles(
                                minimumWidth: minimumCardWidth,
                                isAccessibilitySize: dynamicTypeSize.isAccessibilitySize
                            ),
                            spacing: 12
                        ) {
                            ForEach(items) { item in
                                NavigationLink(value: item) {
                                    InventoryGridItemView(item: item)
                                }
                                .buttonStyle(.plain)
                                .contextMenu {
                                    InventoryItemContextMenu(
                                        item: item,
                                        onEdit: { itemToEdit = $0 },
                                        onDelete: { itemToDelete = $0 }
                                    )
                                }
                            }
                        }
                    }
                }
                .padding()
            }
        }
        .navigationTitle(isGone ? "" : model.name)
        .themedBackground()
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Edit", systemImage: "pencil") {
                    showingEditor = true
                }
            }
            ToolbarItem(placement: .secondaryAction) {
                Button("Delete", systemImage: "trash", role: .destructive) {
                    modelToDelete = model
                }
            }
        }
        .navigationDestination(for: InventoryItem.self) { item in
            InventoryDetailView(item: item)
        }
        .sheet(isPresented: $showingEditor) {
            editor(model)
        }
        .sheet(item: $itemToEdit) { item in
            AddEditInventoryView(item: item)
                .presentationSizing(.page)
        }
        .managedCollectionDeleteDialog(model: $modelToDelete) {
            dismiss()
        }
        .confirmationDialog(
            "Delete Item?",
            isPresented: isConfirmingItemDelete,
            titleVisibility: .visible,
            presenting: itemToDelete
        ) { item in
            Button("Delete \(item.name)", role: .destructive) {
                modelContext.deleteUndoably(item, named: item.name, notice: undoNotice)
            }
        } message: { _ in
            Text("This item, its photos and its documents will be deleted. You can undo this right afterwards.")
        }
    }
}
