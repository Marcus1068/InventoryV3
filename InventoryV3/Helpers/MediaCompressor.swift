//
//  MediaCompressor.swift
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

import Foundation
import ImageIO
import PDFKit
import UIKit
import UniformTypeIdentifiers

/// Makes stored photos and scanned PDF documents smaller. Works off the main thread; every function
/// returns `nil` when the result would not be clearly smaller, so callers keep the original.
nonisolated enum MediaCompressor {
    /// The longest side of a stored photo, in pixels.
    static let maxPhotoDimension = 800
    static let photoQuality = 0.8
    /// A result must be at most this share of the original to be worth keeping.
    static let worthwhileRatio = 0.9

    /// The photo scaled to `maxPhotoDimension` pixels and stored as JPEG.
    @concurrent
    static func smallerPhoto(_ data: Data, maxDimension: Int = maxPhotoDimension) async -> Data? {
        guard let source = CGImageSourceCreateWithData(data as CFData, nil) else { return nil }
        let options: [CFString: Any] = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceThumbnailMaxPixelSize: maxDimension
        ]
        guard let image = CGImageSourceCreateThumbnailAtIndex(source, 0, options as CFDictionary) else { return nil }
        let output = NSMutableData()
        guard let destination = CGImageDestinationCreateWithData(
            output as CFMutableData, UTType.jpeg.identifier as CFString, 1, nil
        ) else { return nil }
        let properties: [CFString: Any] = [kCGImageDestinationLossyCompressionQuality: photoQuality]
        CGImageDestinationAddImage(destination, image, properties as CFDictionary)
        guard CGImageDestinationFinalize(destination) else { return nil }
        return worthKeeping(output as Data, comparedWith: data)
    }

    /// The resolution scanned pages are stored at: sharp enough to read a receipt.
    static let scanResolution = 150.0
    static let scanQuality = 0.7

    /// The PDF with its scanned pages stored at `scanResolution` as JPEG. Only documents made
    /// of scans are changed: a page with text (an invoice from a shop, a scan with recognised
    /// text) stays as it is, so it remains sharp and searchable. Encrypted documents are left
    /// alone.
    @concurrent
    static func smallerPDF(_ data: Data) async -> Data? {
        guard let document = PDFDocument(data: data), !document.isEncrypted, document.pageCount > 0 else {
            return nil
        }
        let pages = (0..<document.pageCount).compactMap { document.page(at: $0) }
        guard pages.count == document.pageCount,
              pages.allSatisfy({ ($0.string ?? "").trimmingCharacters(in: .whitespacesAndNewlines).isEmpty })
        else { return nil }

        let renderer = UIGraphicsPDFRenderer(bounds: pages[0].bounds(for: .mediaBox))
        var failed = false
        let output = renderer.pdfData { context in
            for page in pages {
                let bounds = page.bounds(for: .mediaBox)
                guard let image = scannedImage(of: page, bounds: bounds) else {
                    failed = true
                    return
                }
                context.beginPage(withBounds: CGRect(origin: .zero, size: bounds.size), pageInfo: [:])
                image.draw(in: CGRect(origin: .zero, size: bounds.size))
            }
        }
        guard !failed, PDFDocument(data: output)?.pageCount == document.pageCount else { return nil }
        return worthKeeping(output, comparedWith: data)
    }

    /// The page as a JPEG-backed image at `scanResolution`, so the PDF stores it as JPEG.
    private static func scannedImage(of page: PDFPage, bounds: CGRect) -> UIImage? {
        let scale = scanResolution / 72
        let size = CGSize(width: bounds.width * scale, height: bounds.height * scale)
        let jpeg = page.thumbnail(of: size, for: .mediaBox).jpegData(compressionQuality: scanQuality)
        return jpeg.flatMap(UIImage.init(data:))
    }

    private static func worthKeeping(_ result: Data, comparedWith original: Data) -> Data? {
        Double(result.count) <= Double(original.count) * worthwhileRatio ? result : nil
    }
}
