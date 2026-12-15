//
//  InventoryItemCard.swift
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

/// Photo card for the inventory grid: a 4:3 photo with status badges, then name,
/// brand · category and price. Every card reserves room for a two-line name, so cards in a row
/// line up; the spare room of a one-line name stays at the bottom, below the price.
struct InventoryItemCard: View {
    let item: InventoryItem

    var body: some View {
        let presentation = InventoryItemPresentation(item: item)
        VStack(alignment: .leading, spacing: 0) {
            Color.clear
                .aspectRatio(4 / 3, contentMode: .fit)
                .overlay { InventoryItemThumbnail(item: item) }
                .clipped()
                .overlay(alignment: .topTrailing) {
                    InventoryItemBadges(presentation: presentation)
                        .padding(8)
                }

            ZStack(alignment: .topLeading) {
                CardTextLayout(title: "–\n–", subtitle: "–", price: 0)
                    .hidden()
                CardTextLayout(
                    title: presentation.title,
                    subtitle: presentation.subtitle,
                    shortSubtitle: presentation.shortSubtitle,
                    price: presentation.price,
                    quantity: presentation.quantity
                )
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
        }
        .inventoryTileStyle()
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(presentation.accessibilityLabel())
    }
}

/// Name (up to two lines), subtitle and price, top-aligned. Also used hidden, with a two-line
/// title, to reserve the same height in every card.
private struct CardTextLayout: View {
    let title: String
    let subtitle: String?
    var shortSubtitle: String?
    let price: Double?
    var quantity = 1

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.headline)
                .lineLimit(2)
            if let subtitle {
                // Falls back to the brand alone rather than truncating "Samsung · Applian…"
                ViewThatFits(in: .horizontal) {
                    Text(subtitle)
                    Text(shortSubtitle ?? subtitle)
                }
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(1)
            }
            InventoryItemPriceText(price: price, quantity: quantity)
        }
    }
}

/// The price in bold, as "6 × €89.00" for several pieces, or an invisible placeholder of the
/// same height when there is none.
struct InventoryItemPriceText: View {
    let price: Double?
    var quantity = 1

    var body: some View {
        if let price {
            Text(verbatim: ItemPriceText.priceLabel(price, quantity: quantity))
                .font(.subheadline)
                .bold()
                .monospacedDigit()
        } else {
            Text(verbatim: "–")
                .font(.subheadline)
                .hidden()
        }
    }
}

#Preview {
    let container = ModelContainer.previewWithSampleData
    let items = (try? container.mainContext.fetch(FetchDescriptor<InventoryItem>())) ?? []
    ScrollView {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 160))]) {
            ForEach(items.prefix(6)) { InventoryItemCard(item: $0) }
        }
        .padding()
    }
    .modelContainer(container)
}
