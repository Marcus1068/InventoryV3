//
//  WarrantyReportContent.swift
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

/// The body of the warranty report PDF.
struct WarrantyReportContent: View {
    let report: WarrantyReport
    let horizon: WarrantyReport.Horizon

    var body: some View {
        if !report.endingSoon.isEmpty {
            ReportItemList(
                title: String(localized: "Ending within \(horizon.months) months"),
                symbolName: "clock.badge.exclamationmark",
                items: report.endingSoon,
                note: { Self.note(for: $0) },
                noteTone: { ReportNoteTone.warranty(of: $0) }
            )
        }
        if !report.running.isEmpty {
            ReportItemList(
                title: String(localized: "Still Covered"),
                symbolName: "checkmark.shield",
                items: report.running,
                note: { Self.note(for: $0) },
                noteTone: { ReportNoteTone.warranty(of: $0) }
            )
        }
        if !report.ended.isEmpty {
            ReportItemList(
                title: String(localized: "Ended"),
                symbolName: "xmark.shield",
                items: report.ended,
                note: { Self.note(for: $0) },
                noteTone: { ReportNoteTone.warranty(of: $0) }
            )
        }
    }

    /// When the warranty ends, and whether the receipt is missing.
    static func note(for item: InventoryItem) -> String? {
        guard let end = WarrantyReport.endNote(for: item) else { return nil }
        return item.pdfData == nil ? "\(end) · \(String(localized: "No Receipt"))" : end
    }
}
