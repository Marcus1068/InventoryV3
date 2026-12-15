//
//  ItemPrintingTests.swift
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

import PDFKit
import SwiftUI
import Testing
@testable import InventoryV3

@Suite("Item printing")
struct ItemPrintingTests {
    /// A PDF with `pages` empty pages.
    private func pdf(pages: Int) -> Data {
        UIGraphicsPDFRenderer(bounds: CGRect(x: 0, y: 0, width: 100, height: 100)).pdfData { context in
            for _ in 0..<pages { context.beginPage() }
        }
    }

    @Test("Only the data sheet is offered without receipt and photo")
    func jobsWithoutAttachments() {
        #expect(ItemPrintJob.available(hasReceipt: false, hasPhoto: false) == [.dataSheet])
    }

    @Test("A receipt and a photo add their print jobs, in menu order")
    func jobsWithAttachments() {
        #expect(
            ItemPrintJob.available(hasReceipt: true, hasPhoto: false) == [.dataSheet, .dataSheetWithReceipt, .receipt]
        )
        #expect(ItemPrintJob.available(hasReceipt: false, hasPhoto: true) == [.dataSheet, .photo])
        #expect(
            ItemPrintJob.available(hasReceipt: true, hasPhoto: true)
                == [.dataSheet, .dataSheetWithReceipt, .receipt, .photo]
        )
    }

    @Test("Empty stored data counts as no receipt and no photo")
    func emptyData() throws {
        let store = try TestModelStore()
        let item = store.item("Lamp")
        item.pdfData = Data()
        item.imageData = Data()
        #expect(ItemPrintJob.available(for: item) == [.dataSheet])
    }

    @Test("The data sheet is one page, and the receipt's pages follow it when asked for")
    func dataSheet() throws {
        let store = try TestModelStore()
        let item = store.item("Television", price: 899, room: store.room("Living Room"), owner: store.owner("Anna"))
        item.serialNumber = "SN-123"
        item.warrantyMonths = 24
        item.remark = "Wall mounted"
        item.pdfData = pdf(pages: 2)
        let defaults = try #require(UserDefaults(suiteName: "ItemPrintingTests"))

        let sheet = try #require(ItemPrinter.dataSheetPDF(for: item, includesReceipt: false, defaults: defaults))
        let document = try #require(PDFDocument(data: sheet))
        #expect(document.pageCount == 1)
        #expect(document.page(at: 0)?.bounds(for: .mediaBox).size == PDFPageLayout.currentPageSize)

        let withReceipt = try #require(ItemPrinter.dataSheetPDF(for: item, includesReceipt: true, defaults: defaults))
        #expect(try #require(PDFDocument(data: withReceipt)).pageCount == 3)
    }
}
