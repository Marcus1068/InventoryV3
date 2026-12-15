//
//  ReportListRow.swift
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

/// An item in a report list in the app: thumbnail, name, a line of detail and an accessory.
struct ReportListRow<Accessory: View>: View {
    let item: InventoryItem
    var detail: String?
    @ViewBuilder var accessory: () -> Accessory

    @ScaledMetric(relativeTo: .body) private var thumbnailSize: CGFloat = 44

    var body: some View {
        HStack {
            InventoryItemThumbnail(item: item)
                .frame(width: thumbnailSize, height: thumbnailSize)
                .clipShape(.rect(cornerRadius: 8))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                // Explicit colors, as a button would tint the text.
                Text(item.name.isEmpty ? String(localized: "Unnamed") : item.name)
                    .foregroundStyle(Color.primary)
                if let detail {
                    Text(detail)
                        .font(.caption)
                        .foregroundStyle(Color.secondary)
                }
            }
            Spacer()
            accessory()
        }
    }
}

extension ReportListRow where Accessory == EmptyView {
    init(item: InventoryItem, detail: String? = nil) {
        self.init(item: item, detail: detail) { EmptyView() }
    }
}
