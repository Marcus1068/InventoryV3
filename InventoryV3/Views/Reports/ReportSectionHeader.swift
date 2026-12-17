//
//  ReportSectionHeader.swift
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

/// The heading above a group of items in a report: symbol and title in the accent colour,
/// the number of items and their value on the right, above a thin accent line.
struct ReportSectionHeader: View {
    let title: String
    let symbolName: String
    var imageData: Data?
    /// Shown on the right; nil for sections that are not a list of items.
    var itemCount: Int?
    /// The value of the items, shown after their number.
    var total: Double?

    var body: some View {
        VStack(spacing: 6) {
            HStack(spacing: 8) {
                if let imageData, let uiImage = UIImage(data: imageData) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 22, height: 22)
                        .clipShape(.circle)
                } else {
                    Image(systemName: symbolName)
                        .foregroundStyle(ReportStyle.accent)
                        .font(.subheadline)
                }
                Text(title)
                    .font(.headline)
                    .foregroundStyle(ReportStyle.accent)
                Spacer()
                if let itemCount {
                    Text("^[\(itemCount) item](inflect: true)")
                        .foregroundStyle(ReportStyle.secondaryText)
                    if let total {
                        Text(verbatim: "·")
                            .foregroundStyle(ReportStyle.secondaryText)
                        Text(total, format: .currency(code: InventoryItemPresentation.currencyCode))
                            .bold()
                            .monospacedDigit()
                            .foregroundStyle(ReportStyle.ink)
                    }
                }
            }
            .font(.caption)
            ReportStyle.accent
                .frame(height: 1.5)
        }
        .padding(.top, 18)
        .keepsWithNext()
    }
}
