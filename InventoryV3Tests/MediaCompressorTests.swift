//
//  MediaCompressorTests.swift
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
import Testing
import UIKit
@testable import InventoryV3

@Suite("Media compressor")
struct MediaCompressorTests {
    /// A noisy photo-like picture, so that it does not compress to nothing.
    private func photo(width: Int, height: Int) -> UIImage {
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        return UIGraphicsImageRenderer(size: CGSize(width: width, height: height), format: format).image { context in
            for row in stride(from: 0, to: height, by: 8) {
                for column in stride(from: 0, to: width, by: 8) {
                    UIColor(hue: .random(in: 0...1), saturation: 0.6, brightness: 0.8, alpha: 1).setFill()
                    context.fill(CGRect(x: column, y: row, width: 8, height: 8))
                }
            }
        }
    }

    /// A page as a phone scans it at 300 dpi: light paper with lines of dark print.
    private func scannedPage() -> UIImage {
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        let size = CGSize(width: 2480, height: 3508)
        return UIGraphicsImageRenderer(size: size, format: format).image { context in
            UIColor(white: 0.95, alpha: 1).setFill()
            context.fill(CGRect(origin: .zero, size: size))
            for row in stride(from: 200, to: 3300, by: 60) {
                UIColor(white: .random(in: 0.1...0.3), alpha: 1).setFill()
                context.fill(CGRect(x: 200, y: row, width: .random(in: 800...2000), height: 30))
            }
        }
    }

    private func pixelSize(of data: Data) throws -> (width: Int, height: Int) {
        let source = try #require(CGImageSourceCreateWithData(data as CFData, nil))
        let image = try #require(CGImageSourceCreateImageAtIndex(source, 0, nil))
        return (image.width, image.height)
    }

    @Test("Photos are scaled to 800 pixels at scale 1, whatever the screen")
    func downscaledPixels() throws {
        let data = try #require(ImageHelper.downscaled(photo(width: 2000, height: 1000)))
        let size = try pixelSize(of: data)
        #expect(size.width == 800)
        #expect(size.height == 400)
    }

    @Test("A large stored photo gets smaller; a small one stays as it is")
    func smallerPhoto() async throws {
        let large = try #require(photo(width: 2400, height: 1800).jpegData(compressionQuality: 0.9))
        let smaller = try #require(await MediaCompressor.smallerPhoto(large))
        #expect(smaller.count < large.count)
        #expect(try pixelSize(of: smaller).width == 800)

        let small = try #require(photo(width: 400, height: 300).jpegData(compressionQuality: 0.5))
        #expect(await MediaCompressor.smallerPhoto(small) == nil)
    }

    @Test("A scanned PDF gets smaller and keeps its pages")
    func smallerPDF() async throws {
        let jpeg = try #require(scannedPage().jpegData(compressionQuality: 0.95))
        let scan = try #require(UIImage(data: jpeg))
        let bounds = CGRect(x: 0, y: 0, width: 595, height: 842)
        let pdf = UIGraphicsPDFRenderer(bounds: bounds).pdfData { context in
            for _ in 0..<2 {
                context.beginPage()
                scan.draw(in: bounds)
            }
        }
        let smaller = try #require(await MediaCompressor.smallerPDF(pdf))
        #expect(smaller.count < pdf.count)
        #expect(try #require(PDFDocument(data: smaller)).pageCount == 2)
    }

    @Test("A PDF with text stays as it is, so it remains sharp and searchable")
    func textPDF() async {
        let bounds = CGRect(x: 0, y: 0, width: 595, height: 842)
        let pdf = UIGraphicsPDFRenderer(bounds: bounds).pdfData { context in
            context.beginPage()
            ("Invoice 123" as NSString).draw(at: CGPoint(x: 50, y: 50), withAttributes: nil)
        }
        #expect(await MediaCompressor.smallerPDF(pdf) == nil)
    }

    @Test("Something that is no PDF is left alone")
    func notAPDF() async {
        #expect(await MediaCompressor.smallerPDF(Data("hello".utf8)) == nil)
    }
}
