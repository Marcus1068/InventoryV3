//
//  InventoryReportView.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 09.03.26.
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

/// The inventory report for the chosen options, as a page with Print and Share.
struct InventoryReportView: View {
    let options: InventoryReportOptions

    @Query(sort: \InventoryItem.name) private var allItems: [InventoryItem]

    var body: some View {
        ReportDocumentView(document: Self.document(for: options.items(from: allItems), options: options))
    }

    /// The inventory report of `items`, already chosen by `options`.
    static func document(
        for items: [InventoryItem],
        options: InventoryReportOptions
    ) -> ReportDocument<InventoryReportContent> {
        ReportDocument(
            title: "Inventory Report",
            items: items,
            attachments: options.attachesDocuments ? items.compactMap(\.pdfData) : []
        ) {
            InventoryReportContent(
                groups: ReportGroup.grouping(items, by: options.grouping),
                showsPhotos: options.showsPhotos
            )
        }
    }
}

#Preview {
    InventoryReportView(options: InventoryReportOptions())
        .modelContainer(.previewWithSampleData)
}
