//
//  ReportPDFPages.swift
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

/// The pages of a report PDF, one below the other, as they will be printed.
struct ReportPDFPages: View {
    let url: URL

    @State private var pages: [UIImage] = []

    var body: some View {
        LazyVStack(spacing: 16) {
            ForEach(pages.enumerated(), id: \.offset) { index, page in
                Image(uiImage: page)
                    .resizable()
                    .scaledToFit()
                    .shadow(color: .black.opacity(0.18), radius: 12, y: 4)
                    .accessibilityLabel(Text("Page \(index + 1) of \(pages.count)"))
            }
        }
        .frame(maxWidth: 720)
        .padding()
        .frame(maxWidth: .infinity)
        .task(id: url) {
            pages = Self.pageImages(of: url)
        }
    }

    /// Every page of the PDF at `url`, rendered sharp enough for a large screen.
    private static func pageImages(of url: URL) -> [UIImage] {
        guard let document = PDFDocument(url: url) else { return [] }
        return (0..<document.pageCount).compactMap { index in
            guard let page = document.page(at: index) else { return nil }
            let size = page.bounds(for: .mediaBox).size
            let scale = 1440 / max(size.width, 1)
            return page.thumbnail(of: CGSize(width: size.width * scale, height: size.height * scale), for: .mediaBox)
        }
    }
}
