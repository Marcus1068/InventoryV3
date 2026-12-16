//
//  ReportPDFRendererTests.swift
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

@Suite("Report PDFs")
struct ReportPDFRendererTests {
    /// A PDF with `pages` empty pages.
    private func pdf(pages: Int) -> Data {
        UIGraphicsPDFRenderer(bounds: CGRect(x: 0, y: 0, width: 100, height: 100)).pdfData { context in
            for _ in 0..<pages { context.beginPage() }
        }
    }

    /// The offsets `PageBreakingStack` gives views of these heights.
    private func breaks(
        _ heights: [CGFloat],
        _ keepsWithNext: [Bool],
        _ pageHeight: CGFloat,
        first firstPageHeight: CGFloat? = nil
    ) -> [CGFloat] {
        PageBreakingStack.offsets(
            heights: heights, keepsWithNext: keepsWithNext,
            pageHeight: pageHeight, firstPageHeight: firstPageHeight
        )
    }

    @Test("Documents are appended after the report, unreadable ones are skipped")
    func appending() throws {
        let data = ReportPDFRenderer.appending([pdf(pages: 2), Data([0, 1, 2]), pdf(pages: 1)], to: pdf(pages: 1))
        #expect(try #require(PDFDocument(data: data)).pageCount == 4)
    }

    @Test("A long report is split into pages of the region's paper size")
    func pages() throws {
        let pageSize = PDFPageLayout.currentPageSize
        let data = try #require(ReportPDFRenderer.makePDF(title: "Test") { _, _ in
            Color.white.frame(height: pageSize.height * 2.5)
        })
        let document = try #require(PDFDocument(data: data))
        #expect(document.pageCount == 3)
        #expect(document.page(at: 0)?.bounds(for: .mediaBox).size == pageSize)
    }

    @Test("A row that would be cut by a page break moves to the next page")
    func pageBreak() {
        let offsets = breaks([60, 30, 30], [false, false, false], 100)
        #expect(offsets == [0, 60, 100])
    }

    @Test("A heading moves to the next page with the row after it")
    func keepsWithNext() {
        let offsets = breaks([80, 10, 30], [false, true, false], 100)
        #expect(offsets == [0, 100, 110])
    }

    @Test("A view taller than a page, or without page breaks, is not moved")
    func noMove() {
        #expect(breaks([50, 200], [false, false], 100) == [0, 50])
        #expect(breaks([90, 90], [false, false], 0) == [0, 90])
    }

    @Test("The first page, without a page header, holds more before the first break")
    func tallerFirstPage() {
        // First page 130, then 100 per page: 120 fits on the first page, the next 30 does not.
        #expect(breaks([120, 30, 60, 50], [false, false, false, false], 100, first: 130) == [0, 130, 160, 230])
    }
}
