//
//  DamageClaimView.swift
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

/// Describe a loss and pick the affected items, then create a claim for the insurance.
struct DamageClaimView: View {
    @Query(sort: \InventoryItem.name) private var allItems: [InventoryItem]

    @State private var claim = DamageClaim()
    @State private var attachesDocuments = true
    @State private var showingClaim = false

    var body: some View {
        let items = claim.items(from: allItems)
        let document = ReportDocument(
            title: "Damage Claim",
            items: items,
            attachments: attachesDocuments ? items.compactMap(\.pdfData) : []
        ) {
            DamageClaimContent(claim: claim, items: items)
        }
        Form {
            Section("Incident") {
                Picker("Type of Loss", selection: $claim.incident) {
                    ForEach(DamageIncident.allCases) { incident in
                        Text(incident.title).tag(incident)
                    }
                }
                DatePicker("Date", selection: $claim.date, in: ...Date.now, displayedComponents: .date)
                TextField("What happened?", text: $claim.description, axis: .vertical)
                    .lineLimit(3, reservesSpace: true)
            }

            Section {
                NavigationLink {
                    DamageClaimItemPicker(items: allItems.inStock, claim: $claim)
                } label: {
                    Label("Choose Items", systemImage: "checklist")
                }
                ForEach(items) { item in
                    ReportListRow(item: item, detail: item.roomName) {
                        Text(verbatim: ItemPriceText.valueLabel(for: item))
                            .monospacedDigit()
                            .foregroundStyle(.secondary)
                    }
                    .swipeActions {
                        Button("Remove", systemImage: "minus.circle", role: .destructive) {
                            claim.toggle(item)
                        }
                    }
                }
            } header: {
                Text("Affected Items")
            } footer: {
                if !items.isEmpty {
                    Text("""
                        ^[\(items.count) item](inflect: true) · \
                        \(items.totalPrice, format: .currency(code: InventoryItemPresentation.currencyCode))
                        """)
                }
            }

            Section {
                Toggle("Attach Receipts", isOn: $attachesDocuments)
                Button("Create Claim", systemImage: "doc.richtext") {
                    showingClaim = true
                }
                .disabled(items.isEmpty)
                ReportPrintButton(document: document)
                    .disabled(items.isEmpty)
            } footer: {
                Text("The claim lists each item with its photo, serial number, purchase date and price.")
            }
        }
        .navigationTitle("Damage Claim")
        .themedBackground()
        .reportPrintCommand(document, isEnabled: !items.isEmpty && !showingClaim)
        .sheet(isPresented: $showingClaim) {
            ReportDocumentView(document: document)
                .presentationSizing(.page)
        }
    }
}

#Preview {
    NavigationStack {
        DamageClaimView()
    }
    .modelContainer(.previewWithSampleData)
}
