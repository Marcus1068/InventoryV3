//
//  ReportPage.swift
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

/// A report as one white page: the title card with the name and address from the profile,
/// the key figures, the content and, optionally, a closing footer. The PDF splits it into pages, which have footers
/// of their own.
struct ReportPage<Content: View>: View {
    let title: LocalizedStringResource
    let items: [InventoryItem]
    /// The height of the content on one PDF page, so that no row is cut by a page break.
    var pageHeight: CGFloat = 0
    /// The height of the content on the first page, which has no page header.
    var firstPageHeight: CGFloat?
    var showsFooter = false
    var ownerName = ""
    var ownerAddress = ""
    /// Whether the tiles with the number, value, rooms and warranties of the items are shown.
    var showsSummary = true
    @ViewBuilder let content: () -> Content

    var body: some View {
        PageBreakingStack(pageHeight: pageHeight, firstPageHeight: firstPageHeight) {
            ReportBanner(title: title, ownerName: ownerName, ownerAddress: ownerAddress)
                .padding(.bottom, showsSummary ? 10 : 4)
            if showsSummary {
                ReportSummaryTiles(summary: ReportSummary(items: items))
                    .padding(.bottom, 4)
            }
            content()
            if showsFooter {
                ReportFooter()
            }
        }
        .background(.white)
        // Paper is white in dark mode too, so the text stays dark, as in the PDF.
        .environment(\.colorScheme, .light)
    }
}
