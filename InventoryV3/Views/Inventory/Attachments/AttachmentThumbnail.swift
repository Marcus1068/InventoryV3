//
//  AttachmentThumbnail.swift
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

import PDFKit
import SwiftUI

/// A small picture of an attachment: the photo, or the first page of the document.
/// Made in the background, so long lists stay smooth.
struct AttachmentThumbnail: View {
    let data: Data
    let kind: AttachmentKind
    /// Large in the strip on the item page, small in the edit form.
    var isLarge = false

    @State private var image: UIImage?
    @ScaledMetric(relativeTo: .body) private var smallSize: CGFloat = 44
    @ScaledMetric(relativeTo: .body) private var largeSize: CGFloat = 88

    private var size: CGFloat { isLarge ? largeSize : smallSize }

    var body: some View {
        Group {
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                Image(systemName: kind.symbolName)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.quaternary)
            }
        }
        .frame(width: size, height: size)
        .clipShape(.rect(cornerRadius: isLarge ? 8 : 6))
        .accessibilityHidden(true)
        .task(id: data) {
            image = await Self.thumbnail(of: data, kind: kind, side: 240)
        }
    }

    @concurrent
    nonisolated private static func thumbnail(of data: Data, kind: AttachmentKind, side: CGFloat) async -> UIImage? {
        let target = CGSize(width: side, height: side)
        switch kind {
        case .photo:
            return await UIImage(data: data)?.byPreparingThumbnail(ofSize: target)
        case .document:
            guard let page = PDFDocument(data: data)?.page(at: 0) else { return nil }
            return page.thumbnail(of: target, for: .mediaBox)
        }
    }
}
