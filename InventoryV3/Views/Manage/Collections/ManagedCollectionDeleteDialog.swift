//
//  ManagedCollectionDeleteDialog.swift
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

/// Asks before deleting a room, brand, category or owner. Its items are kept; they only lose
/// the assignment (the relationships use the nullify delete rule).
private struct ManagedCollectionDeleteDialog<Model: ManagedCollection>: ViewModifier {
    @Binding var model: Model?
    let onDeleted: () -> Void

    @Environment(\.modelContext) private var modelContext
    @Environment(UndoNotice.self) private var undoNotice: UndoNotice?

    func body(content: Content) -> some View {
        let isPresented = Binding(
            get: { model != nil },
            set: { if !$0 { model = nil } }
        )
        content
            .confirmationDialog(
                Text("Delete \(model?.name ?? "")?"),
                isPresented: isPresented,
                titleVisibility: .visible,
                presenting: model
            ) { model in
                Button("Delete", role: .destructive) {
                    onDeleted()
                    modelContext.deleteUndoably(model, named: model.name, notice: undoNotice)
                }
            } message: { _ in
                Text("Items assigned to it stay in your inventory.")
            }
    }
}

extension View {
    /// Confirms and performs deleting `model` while it is non-nil. `onDeleted` runs just before
    /// the deletion, for example to leave a page that shows the model.
    func managedCollectionDeleteDialog<Model: ManagedCollection>(
        model: Binding<Model?>,
        onDeleted: @escaping () -> Void = {}
    ) -> some View {
        modifier(ManagedCollectionDeleteDialog(model: model, onDeleted: onDeleted))
    }
}
