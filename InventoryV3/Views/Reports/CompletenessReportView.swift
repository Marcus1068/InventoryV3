//
//  CompletenessReportView.swift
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

/// Items that lack a photo, price, serial number, purchase date or receipt, to complete
/// one by one.
struct CompletenessReportView: View {
    @Query(sort: \InventoryItem.name) private var items: [InventoryItem]
    /// Only items lacking this detail; nil shows every incomplete item.
    @State private var filter: MissingDetail?
    @State private var itemToEdit: InventoryItem?
    @State private var showingPDF = false

    var body: some View {
        let report = CompletenessReport(items: items)
        let entries = report.entries(missing: filter)
        let document = ReportDocument(title: "Completeness", items: entries.map(\.item)) {
            CompletenessReportContent(report: report, filter: filter)
        }
        List {
            Section {
                CompletenessSummary(report: report)
                Picker("Missing", selection: $filter) {
                    Text("Anything").tag(MissingDetail?.none)
                    ForEach(MissingDetail.allCases) { detail in
                        Text("\(Text(detail.title)) (\(report.count(missing: detail)))")
                            .tag(Optional(detail))
                    }
                }
            }
            if entries.isEmpty {
                ContentUnavailableView(
                    "Nothing Missing",
                    systemImage: "checkmark.seal",
                    description: Text("These items have every detail.")
                )
            } else {
                Section {
                    ForEach(entries) { entry in
                        Button {
                            itemToEdit = entry.item
                        } label: {
                            ReportListRow(item: entry.item, detail: CompletenessSummary.missingText(entry.missing)) {
                                Image(systemName: "pencil")
                                    .foregroundStyle(.tint)
                                    .accessibilityHidden(true)
                            }
                        }
                        .accessibilityHint(Text("Opens the item to complete it."))
                    }
                } footer: {
                    Text("Tap an item to add what is missing.")
                }
            }
        }
        .navigationTitle("Completeness")
        .themedBackground()
        .toolbar {
            ReportPrintButton(document: document)
                .disabled(entries.isEmpty)
            Button("Create PDF", systemImage: "doc.richtext") {
                showingPDF = true
            }
            .disabled(entries.isEmpty)
        }
        .reportPrintCommand(document, isEnabled: !entries.isEmpty && !showingPDF && itemToEdit == nil)
        .sheet(isPresented: $showingPDF) {
            ReportDocumentView(document: document)
                .presentationSizing(.page)
        }
        .sheet(item: $itemToEdit) { item in
            AddEditInventoryView(item: item)
                .presentationSizing(.page)
        }
    }
}

#Preview {
    NavigationStack {
        CompletenessReportView()
    }
    .modelContainer(.previewWithSampleData)
}
