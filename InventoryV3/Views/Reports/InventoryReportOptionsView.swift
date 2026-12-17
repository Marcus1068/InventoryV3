//
//  InventoryReportOptionsView.swift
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

/// Choose what the inventory report includes and how it looks, then create it.
struct InventoryReportOptionsView: View {
    @Query(sort: \InventoryItem.name) private var items: [InventoryItem]
    @Query(sort: \Room.name) private var rooms: [Room]
    @Query(sort: \Owner.name) private var owners: [Owner]
    @Query(sort: \ItemCategory.name) private var categories: [ItemCategory]

    @State private var options = InventoryReportOptions()
    @State private var showingReport = false

    var body: some View {
        let included = options.items(from: items)
        let document = InventoryReportView.document(for: included, options: options)
        Form {
            Section {
                ReportFilterLink(title: "Rooms", models: rooms, selection: $options.roomIDs)
                ReportFilterLink(title: "Owners", models: owners, selection: $options.ownerIDs)
                ReportFilterLink(title: "Categories", models: categories, selection: $options.categoryIDs)
            } header: {
                Text("Include")
            } footer: {
                Text("""
                    ^[\(included.count) item](inflect: true) · \
                    \(included.totalPrice, format: .currency(code: InventoryItemPresentation.currencyCode))
                    """)
            }

            Section {
                Picker("Group By", selection: $options.grouping) {
                    ForEach(ReportGrouping.allCases) { grouping in
                        Text(grouping.title).tag(grouping)
                    }
                }
                Toggle("Photos", isOn: $options.showsPhotos)
                Toggle("Attach Receipts", isOn: $options.attachesDocuments)
            } header: {
                Text("Layout")
            } footer: {
                Text("Attach Receipts adds the PDF documents of the items, such as receipts, after the report.")
            }

            Section {
                Button("Create Report", systemImage: "doc.richtext") {
                    showingReport = true
                }
                .disabled(included.isEmpty)
                ReportPrintButton(document: document)
                    .disabled(included.isEmpty)
            }
        }
        .navigationTitle("Inventory Report")
        .themedBackground()
        .reportPrintCommand(document, isEnabled: !included.isEmpty && !showingReport)
        .sheet(isPresented: $showingReport) {
            InventoryReportView(options: options)
                .presentationSizing(.page)
        }
    }
}

#Preview {
    NavigationStack {
        InventoryReportOptionsView()
    }
    .modelContainer(.previewWithSampleData)
}
