//
//  SampleDocumentRenderer.swift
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

/// Renders the pictures and documents of sample items: symbol tiles and type plates as JPEG,
/// receipts as PDF.
enum SampleDocumentRenderer {
    /// A view rendered at 2× scale as JPEG data.
    static func jpeg<Content: View>(_ content: Content) -> Data? {
        let renderer = ImageRenderer(content: content)
        renderer.scale = 2
        renderer.isOpaque = true
        return renderer.uiImage?.jpegData(compressionQuality: 0.8)
    }

    /// A view of the given size rendered as a one-page PDF.
    static func pdf<Content: View>(_ content: Content, size: CGSize) -> Data? {
        let renderer = ImageRenderer(content: content.frame(width: size.width, height: size.height))
        let data = NSMutableData()
        renderer.render { _, draw in
            var box = CGRect(origin: .zero, size: size)
            guard let consumer = CGDataConsumer(data: data as CFMutableData),
                  let context = CGContext(consumer: consumer, mediaBox: &box, nil) else { return }
            context.beginPDFPage(nil)
            draw(context)
            context.endPDFPage()
            context.closePDF()
        }
        return data.length > 0 ? data as Data : nil
    }
}
