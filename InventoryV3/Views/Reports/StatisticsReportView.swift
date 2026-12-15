//
//  StatisticsReportView.swift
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

import SwiftData
import SwiftUI

/// Where the value of the inventory lies: by room, category, owner or brand, the most
/// valuable items, and purchases per year.
struct StatisticsReportView: View {
    @Query private var items: [InventoryItem]
    @AppStorage("statisticsGrouping") private var grouping: ReportGrouping = .room
    @State private var showingPDF = false

    var body: some View {
        let statistics = InventoryStatistics(items: items)
        let groups = statistics.groups(by: grouping)
        List {
            if items.isEmpty {
                ContentUnavailableView(
                    "No Items",
                    systemImage: "chart.bar",
                    description: Text("Statistics appear once you add items.")
                )
            } else {
                Section {
                    StatisticsSummary(statistics: statistics)
                }

                Section {
                    Picker("Group By", selection: $grouping) {
                        ForEach(ReportGrouping.allCases) { grouping in
                            Text(grouping.title).tag(grouping)
                        }
                    }
                    .pickerStyle(.segmented)
                    GroupValueChart(groups: groups, barStyle: .tint)
                    ForEach(groups) { group in
                        NavigationLink {
                            ReportGroupItemsView(group: group)
                        } label: {
                            LabeledContent {
                                Text(group.totalPrice, format: .currency(code: InventoryItemPresentation.currencyCode))
                                    .monospacedDigit()
                            } label: {
                                Label(group.title, systemImage: group.symbolName)
                            }
                        }
                    }
                } header: {
                    Text("Value")
                }

                Section("Most Valuable") {
                    ForEach(statistics.mostValuable) { item in
                        NavigationLink(value: item) {
                            ReportListRow(item: item, detail: item.roomName) {
                                Text(item.price, format: .currency(code: InventoryItemPresentation.currencyCode))
                                    .monospacedDigit()
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }

                Section {
                    PurchasesPerYearChart(years: statistics.purchasesPerYear, barStyle: .tint)
                } header: {
                    Text("Purchases per Year")
                } footer: {
                    Text("Items without a purchase date count in the year they were added.")
                }
            }
        }
        .navigationTitle("Statistics")
        .themedBackground()
        .toolbar {
            Button("Create PDF", systemImage: "doc.richtext") {
                showingPDF = true
            }
            .disabled(items.isEmpty)
        }
        .sheet(isPresented: $showingPDF) {
            ReportDocumentView(title: "Statistics", items: items) {
                StatisticsReportContent(statistics: statistics, grouping: grouping)
            }
            .presentationSizing(.page)
        }
    }
}

#Preview {
    NavigationStack {
        StatisticsReportView()
    }
    .modelContainer(.previewWithSampleData)
}
