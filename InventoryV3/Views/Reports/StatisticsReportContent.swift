//
//  StatisticsReportContent.swift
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

/// The body of the statistics PDF.
struct StatisticsReportContent: View {
    let statistics: InventoryStatistics
    let grouping: ReportGrouping
    /// `nil` when no sum insured was entered.
    var coverage: InsuranceCoverage?

    var body: some View {
        if let coverage {
            ReportSectionHeader(title: String(localized: "Insurance"), symbolName: "checkmark.shield")
            InsuranceCoverageView(coverage: coverage, tint: ReportStyle.accent)
                .padding(.vertical)
        }
        ReportSectionHeader(
            title: String(localized: "Value by \(String(localized: grouping.title))"),
            symbolName: "chart.bar"
        )
        GroupValueChart(groups: statistics.groups(by: grouping), barStyle: ReportStyle.accent)
            .padding(.vertical)
        ReportItemList(
            title: String(localized: "Most Valuable"),
            symbolName: "star",
            items: statistics.mostValuable,
            note: { $0.room?.name }
        )
        ReportSectionHeader(title: String(localized: "Purchases per Year"), symbolName: "calendar")
        PurchasesPerYearChart(years: statistics.purchasesPerYear, barStyle: ReportStyle.accent)
            .padding(.vertical)
    }
}
