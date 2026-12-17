//
//  ReportItemList.swift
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

/// A group of items in a report: a section bar, then one row per item. The rows are separate
/// views, so a page break can fall between them.
struct ReportItemList: View {
    let title: String
    let symbolName: String
    var imageData: Data?
    let items: [InventoryItem]
    var showsPhotos = true
    /// The note under an item's price, if any.
    var note: (InventoryItem) -> String? = { _ in nil }
    /// How an item's note is coloured.
    var noteTone: (InventoryItem) -> ReportNoteTone = { _ in .standard }

    var body: some View {
        ReportSectionHeader(
            title: title,
            symbolName: symbolName,
            imageData: imageData,
            itemCount: items.count,
            total: items.totalPrice
        )
        ForEach(items.enumerated(), id: \.element.id) { index, item in
            ReportItemRow(
                item: item,
                showsPhoto: showsPhotos,
                note: note(item),
                noteTone: noteTone(item)
            )
            .overlay(alignment: .bottom) {
                if index < items.count - 1 {
                    ReportStyle.hairline
                        .frame(height: 0.5)
                        .padding(.leading, showsPhotos ? 44 : 0)
                }
            }
        }
    }
}
