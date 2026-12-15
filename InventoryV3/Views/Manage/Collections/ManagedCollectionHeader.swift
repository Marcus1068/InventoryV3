//
//  ManagedCollectionHeader.swift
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

/// Top of a Manage detail page: a wide cover, then the item count, total value and active
/// warranties. The figures stack at accessibility text sizes.
struct ManagedCollectionHeader<Model: ManagedCollection>: View {
    let model: Model
    let summary: ManagedCollectionSummary

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        let layout = dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout())
            : AnyLayout(HStackLayout())
        VStack {
            Color.clear
                .frame(maxWidth: .infinity)
                .frame(height: 180)
                .overlay { ManagedCollectionCover(model: model) }
                .clipShape(.rect(cornerRadius: 16))

            layout {
                ManagedCollectionStat(value: Text(summary.itemCount, format: .number), label: "Items")
                ManagedCollectionStat(
                    value: Text(summary.totalValue, format: .currency(code: InventoryItemPresentation.currencyCode)),
                    label: "Total value"
                )
                ManagedCollectionStat(
                    value: Text(summary.activeWarrantyCount, format: .number),
                    label: "Under warranty"
                )
            }
            // Side by side, all figures take the height of the tallest.
            .fixedSize(horizontal: false, vertical: true)
        }
    }
}
