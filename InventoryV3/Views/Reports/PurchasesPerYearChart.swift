//
//  PurchasesPerYearChart.swift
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

/// Columns with the value of the items bought in each year.
struct PurchasesPerYearChart<Style: ShapeStyle>: View {
    let years: [InventoryStatistics.YearTotal]
    let barStyle: Style

    @ScaledMetric(relativeTo: .caption) private var height: CGFloat = 200

    var body: some View {
        Chart(years) { year in
            BarMark(
                x: .value("Year", String(year.year)),
                y: .value("Value", year.value)
            )
            .foregroundStyle(barStyle)
            .annotation(position: .top) {
                Text("^[\(year.count) item](inflect: true)")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .chartYAxis {
            AxisMarks { value in
                AxisGridLine()
                AxisValueLabel {
                    if let amount = value.as(Double.self) {
                        Text(amount, format: .currency(code: InventoryItemPresentation.currencyCode)
                            .precision(.fractionLength(0)))
                    }
                }
            }
        }
        .frame(height: height)
    }
}
