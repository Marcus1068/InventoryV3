//
//  WarrantyReportSection.swift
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

/// A section of the warranty report in the app; nothing when it has no items.
struct WarrantyReportSection: View {
    let title: LocalizedStringResource
    let items: [InventoryItem]

    var body: some View {
        if !items.isEmpty {
            Section {
                ForEach(items) { item in
                    NavigationLink(value: item) {
                        ReportListRow(item: item, detail: WarrantyReport.endNote(for: item)) {
                            if item.pdfData == nil {
                                Label("No Receipt", systemImage: "doc.badge.ellipsis")
                                    .labelStyle(.iconOnly)
                                    .foregroundStyle(.orange)
                                    .help(Text("No Receipt"))
                            }
                        }
                    }
                }
            } header: {
                Text("\(Text(title)) (\(items.count))")
            }
        }
    }
}
