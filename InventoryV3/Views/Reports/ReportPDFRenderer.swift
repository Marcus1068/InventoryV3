//
//  ReportPDFRenderer.swift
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

/// Turns a report into a PDF on the region's paper (A4 or US Letter): the body is rendered
/// as one tall image and split across pages, each with a footer, and with a header from the
/// second page on (the first page starts with the report's own banner). PDF documents, such as
/// receipts, can be appended.
enum ReportPDFRenderer {
    /// The white border around each page, about 1 cm.
    nonisolated static let pageMargin: CGFloat = 28

    /// The width reports are laid out at: the paper without its margins.
    nonisolated static var contentWidth: CGFloat { PDFPageLayout.currentPageSize.width - 2 * pageMargin }

    /// The PDF of a report with `title` in the page headers, followed by the pages of
    /// `attachments`. `body` makes the report for the height of the content on the first page
    /// and on every page after it.
    static func makePDF<Body: View>(
        title: LocalizedStringResource,
        appending attachments: [Data] = [],
        body: (_ firstPageHeight: CGFloat, _ pageHeight: CGFloat) -> Body
    ) -> Data? {
        let layout = PDFPageLayout(
            pageSize: PDFPageLayout.currentPageSize,
            headerHeight: measuredHeight(PDFPageHeader(title: title, pageIndex: 0, pageCount: 1)),
            footerHeight: measuredHeight(PDFPageFooter(pageIndex: 0, pageCount: 1)),
            margin: pageMargin
        )
        let report = body(layout.firstContentRect.height, layout.contentRect.height)
        guard let bodyImage = renderedImage(report, scale: 2) else { return nil }
        let pageCount = layout.pageCount(forBodyHeight: bodyImage.size.height)

        let headerImages = (0..<pageCount).map { pageIndex in
            pageIndex == 0
                ? nil
                : renderedImage(PDFPageHeader(title: title, pageIndex: pageIndex, pageCount: pageCount), scale: 2)
        }
        let footerImages = (0..<pageCount).map { pageIndex in
            renderedImage(PDFPageFooter(pageIndex: pageIndex, pageCount: pageCount), scale: 2)
        }

        let data = UIGraphicsPDFRenderer(bounds: layout.pageRect).pdfData { context in
            for pageIndex in 0..<pageCount {
                context.beginPage()
                headerImages[pageIndex]?.draw(in: layout.headerRect)

                // This page's slice of the body, clipped to the content band.
                context.cgContext.saveGState()
                context.cgContext.clip(to: layout.contentRect(onPage: pageIndex))
                bodyImage.draw(at: layout.bodyOrigin(onPage: pageIndex))
                context.cgContext.restoreGState()

                footerImages[pageIndex]?.draw(in: layout.footerRect)
            }
        }
        return appending(attachments, to: data)
    }

    /// Writes `data` to a temporary file named after `title` and the current time.
    static func write(_ data: Data, title: LocalizedStringResource) -> URL? {
        let name = "\(String(localized: title))-\(Date.now.formatted(.iso8601))"
            .replacing(":", with: "-")
            .replacing(" ", with: "_")
            .replacing("/", with: "-")
        let url = URL.temporaryDirectory.appending(path: "\(name).pdf")
        do {
            try data.write(to: url)
            return url
        } catch {
            return nil
        }
    }

    /// `data` with the pages of every document in `attachments` added at the end. Documents
    /// that cannot be read are left out.
    static func appending(_ attachments: [Data], to data: Data) -> Data {
        guard !attachments.isEmpty, let document = PDFDocument(data: data) else { return data }
        for attachment in attachments {
            guard let source = PDFDocument(data: attachment) else { continue }
            for index in 0..<source.pageCount {
                guard let page = source.page(at: index)?.copy() as? PDFPage else { continue }
                document.insert(page, at: document.pageCount)
            }
        }
        return document.dataRepresentation() ?? data
    }

    /// Renders a view at content width with its natural height.
    private static func renderedImage<V: View>(_ view: V, scale: CGFloat) -> UIImage? {
        let renderer = ImageRenderer(content: view.frame(width: contentWidth))
        renderer.proposedSize = ProposedViewSize(width: contentWidth, height: nil)
        renderer.scale = scale
        return renderer.uiImage
    }

    /// The natural height of a view at content width.
    private static func measuredHeight<V: View>(_ view: V) -> CGFloat {
        renderedImage(view, scale: 1)?.size.height ?? 56
    }
}
