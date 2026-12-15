//
//  ManagedCollectionCard.swift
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

import SwiftUI

/// Card for a room, brand, category or owner in Manage: a wide cover, then the name,
/// the item count, the total value and thumbnails of the most valuable items.
struct ManagedCollectionCard<Model: ManagedCollection>: View {
    let model: Model

    var body: some View {
        let summary = ManagedCollectionSummary(items: model.items ?? [])
        VStack(alignment: .leading, spacing: 0) {
            Color.clear
                .aspectRatio(16 / 9, contentMode: .fit)
                .overlay { ManagedCollectionCover(model: model) }
                .clipped()

            VStack(alignment: .leading) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(model.name)
                        .font(.headline)
                        .lineLimit(1)
                    Text("^[\(summary.itemCount) item](inflect: true)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    InventoryItemPriceText(price: summary.totalValue > 0 ? summary.totalValue : nil)
                }
                ItemPreviewStrip(summary: summary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
        }
        .inventoryTileStyle()
        .accessibilityElement(children: .combine)
    }
}
