//
//  ManagedCollectionList.swift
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

/// The Manage screen for rooms, brands, categories or owners: a grid of cards. Tapping a card
/// opens its items; touch and hold to edit or delete it.
struct ManagedCollectionList<Model: ManagedCollection, Editor: View>: View {
    let models: [Model]
    /// Which Manage list this is, for "New Room" and the like in the File menu.
    let destination: ManageDestination
    let title: LocalizedStringKey
    let addTitle: LocalizedStringKey
    let emptyTitle: LocalizedStringKey
    let emptySymbol: String
    let emptyDescription: LocalizedStringKey
    /// The add sheet for `nil`, the edit sheet for a model.
    @ViewBuilder let editor: (Model?) -> Editor

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @ScaledMetric(relativeTo: .body) private var minimumCardWidth: CGFloat = 160

    @State private var showingAdd = false
    @State private var modelToEdit: Model?
    @State private var modelToDelete: Model?
    /// The menu bar's link to this window.
    @Environment(WindowCommandCenter.self) private var commands: WindowCommandCenter?

    var body: some View {
        ScrollView {
            LazyVGrid(
                columns: .tiles(
                    minimumWidth: minimumCardWidth,
                    isAccessibilitySize: dynamicTypeSize.isAccessibilitySize
                ),
                spacing: 12
            ) {
                ForEach(models) { model in
                    NavigationLink(value: model) {
                        ManagedCollectionTile(model: model)
                    }
                    .buttonStyle(.plain)
                    .contextMenu {
                        Button("Edit", systemImage: "pencil") {
                            modelToEdit = model
                        }
                        Divider()
                        Button("Delete", systemImage: "trash", role: .destructive) {
                            modelToDelete = model
                        }
                    }
                }
            }
            .padding()
        }
        .navigationTitle(title)
        .themedBackground()
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button(addTitle, systemImage: "plus") {
                    showingAdd = true
                }
            }
        }
        .navigationDestination(for: Model.self) { model in
            ManagedCollectionDetailView(model: model, editor: editor)
        }
        .sheet(isPresented: $showingAdd) {
            editor(nil)
        }
        .sheet(item: $modelToEdit) { model in
            editor(model)
        }
        .managedCollectionDeleteDialog(model: $modelToDelete)
        .overlay {
            if models.isEmpty {
                ContentUnavailableView(emptyTitle, systemImage: emptySymbol, description: Text(emptyDescription))
            }
        }
        .onAppear(perform: handlePendingCommand)
        .onChange(of: commands?.pendingCommand) { handlePendingCommand() }
    }

    /// "New Room" and the like from the File menu.
    private func handlePendingCommand() {
        if commands?.take(where: { $0 == .addCollection(destination) }) != nil {
            showingAdd = true
        }
    }
}
