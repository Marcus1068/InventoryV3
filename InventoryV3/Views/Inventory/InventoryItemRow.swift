//
//  InventoryItemRow.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 14.12.26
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

/// Full-width row tile used instead of the photo card at accessibility text sizes,
/// where a narrow card would cut off the name. Text wraps freely here.
struct InventoryItemRow: View {
    let item: InventoryItem

    @ScaledMetric(relativeTo: .body) private var thumbnailSize: CGFloat = 56

    var body: some View {
        let presentation = InventoryItemPresentation(item: item)
        let side = min(thumbnailSize, 140)
        HStack(alignment: .top) {
            InventoryItemThumbnail(item: item)
                .frame(width: side, height: side)
                .clipShape(.rect(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 4) {
                Text(presentation.title)
                    .font(.headline)
                if let subtitle = presentation.subtitle {
                    // One line if it fits, otherwise brand and category on lines of their own
                    // rather than hyphenating "Applian-ces".
                    ViewThatFits(in: .horizontal) {
                        Text(subtitle)
                            .lineLimit(1)
                        VStack(alignment: .leading) {
                            // A single word wider than the column shrinks a little instead of
                            // being cut off or hyphenated.
                            ForEach(presentation.subtitleParts, id: \.self) { part in
                                Text(part)
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.6)
                            }
                        }
                    }
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                }
                if presentation.price != nil {
                    InventoryItemPriceText(price: presentation.price, quantity: presentation.quantity)
                }
                InventoryItemBadges(presentation: presentation, compact: false)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding()
        .inventoryTileStyle()
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(presentation.accessibilityLabel())
    }
}

#Preview {
    let container = ModelContainer.previewWithSampleData
    let items = (try? container.mainContext.fetch(FetchDescriptor<InventoryItem>())) ?? []
    ScrollView {
        VStack {
            ForEach(items.prefix(3)) { InventoryItemRow(item: $0) }
        }
        .padding()
    }
    .dynamicTypeSize(.accessibility3)
    .modelContainer(container)
}
