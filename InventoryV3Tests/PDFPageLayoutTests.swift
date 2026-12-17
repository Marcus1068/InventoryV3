//
//  PDFPageLayoutTests.swift
//  InventoryV3Tests
//
//  Created by Marcus Deuß on 14.12.26.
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

import CoreGraphics
import Foundation
import Testing
@testable import InventoryV3

@Suite("PDF page layout")
struct PDFPageLayoutTests {
    /// 600 pt high page: 40 header + 10 gap + 500 content + 10 gap + 40 footer. The first page
    /// has no header: 550 content + 10 gap + 40 footer.
    let layout = PDFPageLayout(pageSize: CGSize(width: 400, height: 600), headerHeight: 40, footerHeight: 40)

    @Test("Header, content and footer bands are stacked with gaps")
    func bands() {
        #expect(layout.pageRect == CGRect(x: 0, y: 0, width: 400, height: 600))
        #expect(layout.headerRect == CGRect(x: 0, y: 0, width: 400, height: 40))
        #expect(layout.contentRect == CGRect(x: 0, y: 50, width: 400, height: 500))
        #expect(layout.footerRect == CGRect(x: 0, y: 560, width: 400, height: 40))
        #expect(layout.firstContentRect == CGRect(x: 0, y: 0, width: 400, height: 550))
        #expect(layout.contentRect(onPage: 0) == layout.firstContentRect)
        #expect(layout.contentRect(onPage: 3) == layout.contentRect)
    }

    @Test("Margins move every band inwards and shorten the content bands")
    func margins() {
        let framed = PDFPageLayout(
            pageSize: CGSize(width: 400, height: 600), headerHeight: 40, footerHeight: 40, margin: 20
        )
        #expect(framed.contentWidth == 360)
        #expect(framed.headerRect == CGRect(x: 20, y: 20, width: 360, height: 40))
        #expect(framed.footerRect == CGRect(x: 20, y: 540, width: 360, height: 40))
        #expect(framed.contentRect == CGRect(x: 20, y: 70, width: 360, height: 460))
        #expect(framed.firstContentRect == CGRect(x: 20, y: 20, width: 360, height: 510))
        #expect(framed.bodyOrigin(onPage: 0) == CGPoint(x: 20, y: 20))
        #expect(framed.bodyOrigin(onPage: 1) == CGPoint(x: 20, y: -440))
    }

    @Test("Page count rounds up to whole pages and is at least one", arguments: [
        (0, 1), (1, 1), (550, 1), (550.5, 2), (1050, 2), (1051, 3)
    ] as [(CGFloat, Int)])
    func pageCount(bodyHeight: CGFloat, expected: Int) {
        #expect(layout.pageCount(forBodyHeight: bodyHeight) == expected)
    }

    @Test("Each page shows the next slice of the body in the content band")
    func bodyOrigin() {
        #expect(layout.bodyOrigin(onPage: 0) == CGPoint(x: 0, y: 0))
        #expect(layout.bodyOrigin(onPage: 1) == CGPoint(x: 0, y: -500))
        #expect(layout.bodyOrigin(onPage: 2) == CGPoint(x: 0, y: -1000))
    }

    @Test("Header and footer taller than the page leave no content band but still one page")
    func oversizedDecorations() {
        let cramped = PDFPageLayout(pageSize: CGSize(width: 400, height: 100), headerHeight: 60, footerHeight: 60)
        #expect(cramped.contentRect.height == 0)
        #expect(cramped.pageCount(forBodyHeight: 1000) == 1)
    }

    @Test("A4 is 595 × 842 points")
    func a4() {
        #expect(PDFPageLayout.a4Size == CGSize(width: 595, height: 842))
    }

    @Test("North America prints on US Letter, Europe and unknown regions on A4")
    func paperByRegion() {
        #expect(PDFPageLayout.pageSize(for: Locale.Region("US")) == PDFPageLayout.letterSize)
        #expect(PDFPageLayout.pageSize(for: Locale.Region("CA")) == PDFPageLayout.letterSize)
        #expect(PDFPageLayout.pageSize(for: Locale.Region("DE")) == PDFPageLayout.a4Size)
        #expect(PDFPageLayout.pageSize(for: Locale.Region("GB")) == PDFPageLayout.a4Size)
        #expect(PDFPageLayout.pageSize(for: nil) == PDFPageLayout.a4Size)
    }
}
