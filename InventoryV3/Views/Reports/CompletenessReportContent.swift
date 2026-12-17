//
//  CompletenessReportContent.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 16.12.26.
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

/// The body of the completeness report PDF: how complete the inventory is, then the
/// incomplete items by room, each with what it lacks.
struct CompletenessReportContent: View {
    let report: CompletenessReport
    /// Only items lacking this detail; nil prints every incomplete item.
    let filter: MissingDetail?

    var body: some View {
        CompletenessPaperSummary(report: report, filter: filter)
        ForEach(report.roomGroups(missing: filter)) { group in
            ReportItemList(
                title: group.title,
                symbolName: group.symbolName,
                imageData: group.imageData,
                items: group.items,
                note: { CompletenessSummary.missingText(report.missingDetails(of: $0)) },
                noteTone: { _ in .warning }
            )
        }
    }
}

#Preview {
    let container = ModelContainer.previewWithSampleData
    let items = (try? container.mainContext.fetch(FetchDescriptor<InventoryItem>())) ?? []
    let report = CompletenessReport(items: items)
    ScrollView {
        ReportPage(title: "Completeness", items: report.entries.map(\.item), showsFooter: true) {
            CompletenessReportContent(report: report, filter: nil)
        }
        .frame(width: PDFPageLayout.currentPageSize.width)
    }
    .modelContainer(container)
}
