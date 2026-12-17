//
//  ReportTotalsList.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 17.12.26.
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

/// The end of the inventory report: every group with its number of items and value, then
/// the total. The rows are separate views, so a page break can fall between them.
struct ReportTotalsList: View {
    let groups: [ReportGroup]

    var body: some View {
        ReportSectionHeader(title: String(localized: "Summary"), symbolName: "sum")
        ForEach(groups) { group in
            ReportTotalRow(
                title: group.title,
                symbolName: group.symbolName,
                itemCount: group.items.count,
                total: group.totalPrice
            )
        }
        ReportTotalRow(
            title: String(localized: "Total"),
            symbolName: nil,
            itemCount: groups.reduce(0) { $0 + $1.items.count },
            total: groups.reduce(0) { $0 + $1.totalPrice }
        )
    }
}

/// One line of the totals: a group, or the total when it has no symbol.
private struct ReportTotalRow: View {
    let title: String
    let symbolName: String?
    let itemCount: Int
    let total: Double

    private var isTotal: Bool { symbolName == nil }

    var body: some View {
        HStack(spacing: 8) {
            if let symbolName {
                Image(systemName: symbolName)
                    .foregroundStyle(ReportStyle.accent)
                    .frame(width: 20)
            }
            Text(title)
                .bold(isTotal)
            Spacer()
            Text("^[\(itemCount) item](inflect: true)")
                .foregroundStyle(ReportStyle.secondaryText)
                .font(.caption)
            Text(total, format: .currency(code: InventoryItemPresentation.currencyCode))
                .bold(isTotal)
                .monospacedDigit()
                .frame(minWidth: 96, alignment: .trailing)
        }
        .font(.subheadline)
        .foregroundStyle(ReportStyle.ink)
        .padding(.vertical, isTotal ? 10 : 6)
        .overlay(alignment: isTotal ? .top : .bottom) {
            if isTotal {
                ReportStyle.accent.frame(height: 1.5)
            } else {
                ReportStyle.hairline.frame(height: 0.5)
            }
        }
    }
}
