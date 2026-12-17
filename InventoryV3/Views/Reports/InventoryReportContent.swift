//
//  InventoryReportContent.swift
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

/// The body of the inventory report: the items grouped by room, category, owner or brand,
/// then the value of each group and the total.
struct InventoryReportContent: View {
    let groups: [ReportGroup]
    var showsPhotos = true

    var body: some View {
        ForEach(groups) { group in
            ReportItemList(
                title: group.title,
                symbolName: group.symbolName,
                imageData: group.imageData,
                items: group.items,
                showsPhotos: showsPhotos,
                note: { Self.warrantyNote(for: $0) },
                noteTone: { ReportNoteTone.warranty(of: $0) }
            )
        }
        if !groups.isEmpty {
            ReportTotalsList(groups: groups)
        }
    }

    /// "Warranty until 15.01.2027", "Warranty ended 15.01.2025", or nil for items without a warranty.
    static func warrantyNote(for item: InventoryItem, now: Date = .now) -> String? {
        guard let warrantyEnd = item.warrantyEnd else { return nil }
        let date = warrantyEnd.formatted(date: .numeric, time: .omitted)
        return warrantyEnd > now
            ? String(localized: "Warranty until \(date)")
            : String(localized: "Warranty ended \(date)")
    }
}

#Preview {
    let container = ModelContainer.previewWithSampleData
    let items = (try? container.mainContext.fetch(FetchDescriptor<InventoryItem>())) ?? []
    ScrollView {
        ReportPage(title: "Inventory Report", items: items, showsFooter: true) {
            InventoryReportContent(groups: ReportGroup.grouping(items, by: .room))
        }
        .frame(width: ReportPDFRenderer.contentWidth)
    }
    .modelContainer(container)
}
