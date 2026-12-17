//
//  ReportDocument.swift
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

/// A report ready to become a PDF: its title, its items, the documents appended to it and
/// its body. The preview, the Print buttons and ⌘P all make the PDF from it, so a print
/// looks exactly like the preview.
struct ReportDocument<Content: View> {
    let title: LocalizedStringResource
    /// The items in the report, counted and totalled in its banner.
    let items: [InventoryItem]
    /// PDF documents appended to the report, such as receipts.
    var attachments: [Data] = []
    @ViewBuilder let content: () -> Content

    /// Writes the report as a PDF to a temporary file, with the name and address from the
    /// profile under the banner.
    func makePDF(
        ownerName: String = UserDefaults.standard.string(forKey: "ownerName") ?? "",
        ownerAddress: String = UserDefaults.standard.string(forKey: "ownerAddress") ?? ""
    ) -> URL? {
        let data = ReportPDFRenderer.makePDF(title: title, appending: attachments) { firstPageHeight, pageHeight in
            ReportPage(
                title: title,
                items: items,
                pageHeight: pageHeight,
                firstPageHeight: firstPageHeight,
                ownerName: ownerName,
                ownerAddress: ownerAddress,
                content: content
            )
        }
        guard let data else { return nil }
        return ReportPDFRenderer.write(data, title: title)
    }

    /// Makes the PDF and opens the print dialog for it.
    func printReport() {
        guard let url = makePDF() else { return }
        DocumentPrinter.printPDF(at: url, jobName: String(localized: title))
    }
}
