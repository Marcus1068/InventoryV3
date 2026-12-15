//
//  ItemPreviewStrip.swift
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

/// A row of small thumbnails of the most valuable items, followed by "+n" for the rest.
/// Keeps its height when there are no items, so cards in a row line up.
struct ItemPreviewStrip: View {
    let summary: ManagedCollectionSummary

    @ScaledMetric(relativeTo: .subheadline) private var thumbnailSize: CGFloat = 28

    var body: some View {
        let side = min(thumbnailSize, 40)
        HStack(spacing: 4) {
            ForEach(summary.previewItems) { item in
                InventoryItemThumbnail(item: item)
                    .frame(width: side, height: side)
                    .clipShape(.rect(cornerRadius: 6))
            }
            if summary.hiddenItemCount > 0 {
                Text(summary.hiddenItemCount, format: .number.sign(strategy: .always()))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .monospacedDigit()
                    .lineLimit(1)
            }
        }
        .frame(height: side, alignment: .leading)
        .accessibilityHidden(true)
    }
}
