//
//  ReportItemRow.swift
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

/// One item in a report: photo, name, category and brand, price, and an optional note
/// such as the end of its warranty.
struct ReportItemRow: View {
    let item: InventoryItem
    let isAlternate: Bool
    var showsPhoto = true
    var note: String?
    /// How the note is coloured: grey, or orange or red when it needs attention.
    var noteTone: ReportNoteTone = .standard

    var body: some View {
        HStack(spacing: 10) {
            if showsPhoto {
                ReportItemThumbnail(item: item)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(item.name.isEmpty ? String(localized: "Unnamed") : item.name)
                    .bold()
                    .font(.subheadline)
                    .foregroundStyle(.primary)
                HStack(spacing: 4) {
                    if let category = item.category {
                        Label(category.name, systemImage: category.displaySymbolName)
                    }
                    if let brand = item.brand {
                        Text(verbatim: "·")
                        Text(brand.name)
                    }
                }
                .font(.caption)
                .foregroundStyle(ReportStyle.secondaryText)
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 2) {
                Text(verbatim: ItemPriceText.valueLabel(for: item))
                    .bold()
                    .font(.subheadline)
                if let note {
                    Text(note)
                        .font(.caption)
                        .foregroundStyle(noteTone.color)
                }
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 9)
        .background(isAlternate ? ReportStyle.stripe : .white)
    }
}

/// The item's photo, or its category symbol, as a small square.
private struct ReportItemThumbnail: View {
    let item: InventoryItem

    var body: some View {
        Group {
            if let data = item.imageData, let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
            } else {
                ZStack {
                    ReportStyle.accent.opacity(0.10)
                    Image(systemName: item.category?.displaySymbolName ?? "square.grid.2x2")
                        .foregroundStyle(ReportStyle.accent)
                        .font(.subheadline)
                }
            }
        }
        .frame(width: 34, height: 34)
        .clipShape(.rect(cornerRadius: 6))
    }
}
