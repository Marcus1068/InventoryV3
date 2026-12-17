//
//  WarrantyReportView.swift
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

/// Items whose warranty ends soon, is still running or has ended.
struct WarrantyReportView: View {
    @Query(sort: \InventoryItem.name) private var items: [InventoryItem]
    @AppStorage("warrantyReportHorizon") private var horizon: WarrantyReport.Horizon = .sixMonths
    @State private var showingPDF = false

    var body: some View {
        let report = WarrantyReport(items: items, horizon: horizon)
        let document = ReportDocument(title: "Warranty Report", items: report.items) {
            WarrantyReportContent(report: report, horizon: horizon)
        }
        List {
            Section {
                Picker("Ending Within", selection: $horizon) {
                    ForEach(WarrantyReport.Horizon.allCases) { horizon in
                        Text("\(horizon.months) months").tag(horizon)
                    }
                }
                .pickerStyle(.segmented)
            } footer: {
                Text("The warranty starts on the purchase date, or on the day the item was added if it is unknown.")
            }
            if report.items.isEmpty {
                ContentUnavailableView(
                    "No Warranties",
                    systemImage: "checkmark.shield",
                    description: Text("Items with a warranty appear here.")
                )
            }
            WarrantyReportSection(title: "Ending Soon", items: report.endingSoon)
            WarrantyReportSection(title: "Still Covered", items: report.running)
            WarrantyReportSection(title: "Ended", items: report.ended)
        }
        .navigationTitle("Warranty Report")
        .themedBackground()
        .toolbar {
            ReportPrintButton(document: document)
                .disabled(report.items.isEmpty)
            Button("Create PDF", systemImage: "doc.richtext") {
                showingPDF = true
            }
            .disabled(report.items.isEmpty)
        }
        .reportPrintCommand(document, isEnabled: !report.items.isEmpty && !showingPDF)
        .sheet(isPresented: $showingPDF) {
            ReportDocumentView(document: document)
                .presentationSizing(.page)
        }
    }
}

#Preview {
    NavigationStack {
        WarrantyReportView()
    }
    .modelContainer(.previewWithSampleData)
}
