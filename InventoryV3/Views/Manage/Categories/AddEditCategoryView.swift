//
//  AddEditCategoryView.swift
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

struct AddEditCategoryView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    let category: ItemCategory?
    var onCreated: ((ItemCategory) -> Void)?

    @State private var name: String
    @State private var sfSymbol: String
    @State private var symbolColor: String?

    @Query(sort: \ItemCategory.name) private var existingCategories: [ItemCategory]

    private var isDuplicate: Bool {
        NameMatching.isDuplicate(name, among: existingCategories, excluding: category)
    }

    private var canSave: Bool {
        NameMatching.canSave(name, among: existingCategories, excluding: category)
    }

    init(category: ItemCategory?, onCreated: ((ItemCategory) -> Void)? = nil) {
        self.category = category
        self.onCreated = onCreated
        _name = State(initialValue: category?.name ?? "")
        _sfSymbol = State(initialValue: category?.sfSymbol ?? "square.grid.2x2")
        _symbolColor = State(initialValue: category?.symbolColor)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Details") {
                    TextField("Name", text: $name)
                    if isDuplicate {
                        Text("A category with this name already exists.")
                            .font(.caption)
                            .foregroundStyle(.red)
                    }
                    NavigationLink {
                        SFSymbolPicker(selection: $sfSymbol, color: $symbolColor, context: .category)
                    } label: {
                        HStack {
                            Text("Symbol")
                            Spacer()
                            Image(systemName: SystemSymbol.name(sfSymbol, fallback: "square.grid.2x2"))
                                .foregroundStyle(
                                    SymbolColor.color(named: symbolColor).map { AnyShapeStyle($0) }
                                        ?? AnyShapeStyle(.secondary)
                                )
                        }
                    }
                }
            }
            .navigationTitle(category == nil ? "Add Category" : "Edit Category")
            .themedBackground()
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }
                        .disabled(!canSave)
                }
            }
        }
    }

    private func save() {
        if let category {
            category.name = NameMatching.cleaned(name)
            category.sfSymbol = sfSymbol
            category.symbolColor = symbolColor
        } else {
            let newCategory = ItemCategory()
            newCategory.name = NameMatching.cleaned(name)
            newCategory.sfSymbol = sfSymbol
            newCategory.symbolColor = symbolColor
            modelContext.insert(newCategory)
            onCreated?(newCategory)
        }
        dismiss()
    }
}
