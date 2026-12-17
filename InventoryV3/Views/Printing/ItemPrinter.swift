//
//  ItemPrinter.swift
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

/// Prints an item's data sheet, receipt or photo with the system print dialog, which also
/// shows a preview.
enum ItemPrinter {
    /// Builds what `job` prints for `item` and opens the print dialog.
    static func perform(_ job: ItemPrintJob, for item: InventoryItem) {
        let name = item.name.isEmpty ? String(localized: "Unnamed") : item.name
        switch job {
        case .dataSheet, .dataSheetWithReceipt:
            let includesReceipt = job == .dataSheetWithReceipt && item.hasReceipt
            guard let data = dataSheetPDF(for: item, includesReceipt: includesReceipt) else { return }
            DocumentPrinter.printPDF(data, jobName: name)
        case .receipt:
            guard let data = item.pdfData, item.hasReceipt else { return }
            DocumentPrinter.printPDF(data, jobName: String(localized: "Receipt: \(name)"))
        case .photo:
            guard let data = item.imageData, let image = UIImage(data: data) else { return }
            DocumentPrinter.printImage(image, jobName: name)
        }
    }

    /// The data sheet of `item` as a PDF, followed by its receipt when `includesReceipt` is true.
    static func dataSheetPDF(
        for item: InventoryItem,
        includesReceipt: Bool,
        defaults: UserDefaults = .standard
    ) -> Data? {
        // The same name and address as on the reports, from the profile in the settings.
        let ownerName = defaults.string(forKey: "ownerName") ?? ""
        let ownerAddress = defaults.string(forKey: "ownerAddress") ?? ""
        let attachments = includesReceipt ? [item.pdfData].compactMap(\.self) : []
        return ReportPDFRenderer.makePDF(title: "Data Sheet", appending: attachments) { firstPageHeight, pageHeight in
            ReportPage(
                title: "Data Sheet",
                items: [item],
                pageHeight: pageHeight,
                firstPageHeight: firstPageHeight,
                ownerName: ownerName,
                ownerAddress: ownerAddress,
                showsSummary: false
            ) {
                ItemDataSheetContent(item: item, includesReceipt: includesReceipt)
            }
        }
    }
}
