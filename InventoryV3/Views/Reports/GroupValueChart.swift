//
//  GroupValueChart.swift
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

import Charts
import SwiftUI

/// Horizontal bars with the total value of each group, the most valuable on top.
struct GroupValueChart<Style: ShapeStyle>: View {
    let groups: [ReportGroup]
    let barStyle: Style

    @ScaledMetric(relativeTo: .caption) private var rowHeight: CGFloat = 46

    var body: some View {
        Chart(groups) { group in
            BarMark(
                x: .value("Value", group.totalPrice),
                y: .value("Group", group.title),
                height: .ratio(0.35)
            )
            .foregroundStyle(barStyle)
            // The name above the bar, so it fits on a narrow screen.
            .annotation(position: .top, alignment: .leading, spacing: 2) {
                Text(group.title)
                    .font(.caption)
            }
            .annotation(position: .trailing) {
                Text(group.totalPrice, format: .currency(code: InventoryItemPresentation.currencyCode)
                    .precision(.fractionLength(0)))
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .chartXAxis(.hidden)
        .chartYAxis(.hidden)
        .frame(height: rowHeight * CGFloat(max(groups.count, 1)))
    }
}
