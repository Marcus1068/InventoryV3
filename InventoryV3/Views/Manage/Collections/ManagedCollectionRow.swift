//
//  ManagedCollectionRow.swift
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

/// Full-width row used instead of the card at accessibility text sizes, where a narrow card
/// would cut off the name. Text wraps freely here.
struct ManagedCollectionRow<Model: ManagedCollection>: View {
    let model: Model

    @ScaledMetric(relativeTo: .body) private var coverSize: CGFloat = 56

    var body: some View {
        let summary = ManagedCollectionSummary(items: model.items ?? [])
        let side = min(coverSize, 140)
        HStack(alignment: .top) {
            ManagedCollectionCover(model: model)
                .frame(width: side, height: side)
                .clipShape(.rect(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 4) {
                Text(model.name)
                    .font(.headline)
                Text("^[\(summary.itemCount) item](inflect: true)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                if summary.totalValue > 0 {
                    InventoryItemPriceText(price: summary.totalValue)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding()
        .inventoryTileStyle()
        .accessibilityElement(children: .combine)
    }
}
