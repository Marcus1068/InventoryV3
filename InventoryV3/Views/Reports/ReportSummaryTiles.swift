//
//  ReportSummaryTiles.swift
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

/// A row of tiles with a report's key figures, under its title card.
struct ReportSummaryTiles: View {
    let summary: ReportSummary

    var body: some View {
        HStack(spacing: 10) {
            ReportSummaryTile(label: "Items", symbolName: "shippingbox") {
                Text(summary.itemCount, format: .number)
            }
            ReportSummaryTile(label: "Total Value", symbolName: "banknote") {
                Text(
                    summary.totalValue,
                    format: .currency(code: InventoryItemPresentation.currencyCode).precision(.fractionLength(0))
                )
            }
            ReportSummaryTile(label: "Rooms", symbolName: "door.left.hand.open") {
                Text(summary.roomCount, format: .number)
            }
            ReportSummaryTile(label: "Active Warranties", symbolName: "checkmark.shield") {
                Text(summary.activeWarrantyCount, format: .number)
            }
        }
    }
}

/// One key figure: a symbol and label above a large number.
private struct ReportSummaryTile<Value: View>: View {
    let label: LocalizedStringResource
    let symbolName: String
    @ViewBuilder let value: () -> Value

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Label {
                Text(label)
            } icon: {
                Image(systemName: symbolName)
                    .foregroundStyle(ReportStyle.accent)
            }
            .font(.caption)
            .foregroundStyle(ReportStyle.secondaryText)
            .lineLimit(1)
            value()
                .font(.title3).bold()
                .monospacedDigit()
                .foregroundStyle(ReportStyle.ink)
                .lineLimit(1)
                .minimumScaleFactor(0.6)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(ReportStyle.stripe, in: .rect(cornerRadius: 10))
        .overlay {
            RoundedRectangle(cornerRadius: 10)
                .strokeBorder(ReportStyle.hairline, lineWidth: 0.5)
        }
    }
}
