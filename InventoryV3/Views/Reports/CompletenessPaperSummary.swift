//
//  CompletenessPaperSummary.swift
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

import SwiftUI

/// The top of the printed completeness report: how many items are complete, which detail
/// the report is limited to, and how many items lack each detail.
struct CompletenessPaperSummary: View {
    let report: CompletenessReport
    let filter: MissingDetail?

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("\(report.completeCount) of \(report.itemCount) items complete")
                .bold()
                .font(.subheadline)
            if let filter {
                Text("Only items without: \(Text(filter.title))")
                    .font(.caption)
                    .foregroundStyle(ReportStyle.secondaryText)
            }
            HStack(spacing: 14) {
                ForEach(MissingDetail.allCases) { detail in
                    Label {
                        Text("\(Text(detail.title)): \(report.count(missing: detail))")
                    } icon: {
                        Image(systemName: detail.symbolName)
                            .foregroundStyle(ReportStyle.accent)
                    }
                }
            }
            .font(.caption)
            .foregroundStyle(ReportStyle.secondaryText)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
