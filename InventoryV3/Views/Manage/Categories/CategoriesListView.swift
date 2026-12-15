//
//  CategoriesListView.swift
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

import SwiftData
import SwiftUI

/// Categories in Manage, as cards with their items. See `ManagedCollectionList`.
struct CategoriesListView: View {
    @Query(sort: \ItemCategory.name) private var categories: [ItemCategory]

    var body: some View {
        ManagedCollectionList(
            models: categories,
            destination: .categories,
            title: "Categories",
            addTitle: "Add Category",
            emptyTitle: "No Categories",
            emptySymbol: "square.grid.2x2",
            emptyDescription: "Tap + to add a category."
        ) { category in
            AddEditCategoryView(category: category)
        }
    }
}

#Preview {
    NavigationStack {
        CategoriesListView()
    }
    .modelContainer(.previewWithSampleData)
}
