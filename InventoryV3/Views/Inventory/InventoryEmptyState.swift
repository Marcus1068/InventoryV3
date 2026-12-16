//
//  InventoryEmptyState.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 16.12.26.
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
import TipKit

/// Shown when the inventory has nothing to list: no items yet, or none that match the filters.
/// An empty inventory points to the sample household.
struct InventoryEmptyState: View {
    let isFiltering: Bool

    var body: some View {
        ContentUnavailableView {
            Label(isFiltering ? "No Results" : "No Items", systemImage: "list.bullet.rectangle")
        } description: {
            Text(isFiltering
                ? "No items match the current filters."
                : "Tap + to add your first inventory item.")
        } actions: {
            if !isFiltering {
                TipView(SampleDataTip())
                    .frame(maxWidth: 420)
            }
        }
    }
}

#Preview {
    InventoryEmptyState(isFiltering: false)
}
