//
//  SampleDataGeneratorTests.swift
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

import PDFKit
import SwiftData
import Testing
import UIKit
@testable import InventoryV3

@Suite("Sample data generator")
struct SampleDataGeneratorTests {
    let store: TestModelStore

    init() throws {
        store = try TestModelStore()
    }

    @Test("Generating into an empty store inserts the whole catalog")
    func generateIntoEmptyStore() throws {
        let result = SampleDataGenerator.generate(in: store.context, language: .english)

        let supportingCount = SampleDataCatalog.rooms.count + SampleDataCatalog.brands.count
            + SampleDataCatalog.categories.count + SampleDataCatalog.owners.count
        #expect(result.itemsInserted == SampleDataCatalog.items.count)
        #expect(result.itemsSkipped == 0)
        #expect(result.supportingInserted == supportingCount)
        #expect(try store.items().count == SampleDataCatalog.items.count)
        #expect(try store.items().allSatisfy { $0.room != nil && $0.category != nil && $0.owner != nil })
    }

    @Test("Generating twice adds nothing the second time")
    func generateTwice() throws {
        SampleDataGenerator.generate(in: store.context, language: .english)
        let second = SampleDataGenerator.generate(in: store.context, language: .english)

        #expect(second.nothingAdded)
        #expect(second.itemsSkipped == SampleDataCatalog.items.count)
        #expect(try store.items().count == SampleDataCatalog.items.count)
        #expect(try store.fetchAll(Room.self).count == SampleDataCatalog.rooms.count)
    }

    @Test("Existing entities are reused, matched ignoring case")
    func reusesExistingEntities() throws {
        let study = store.room("study")
        store.item("MACBOOK PRO 14\"")

        let result = SampleDataGenerator.generate(in: store.context, language: .english)

        #expect(result.itemsSkipped == 1)
        #expect(try store.fetchAll(Room.self).count == SampleDataCatalog.rooms.count)
        #expect(try store.items().contains { $0.room === study })
    }

    @Test("Every catalog item references entities that exist in the catalog")
    func catalogIsConsistent() {
        let rooms = Set(SampleDataCatalog.rooms.map(\.key))
        let brands = Set(SampleDataCatalog.brands.map(\.key))
        let categories = Set(SampleDataCatalog.categories.map(\.key))
        let owners = Set(SampleDataCatalog.owners.map(\.key))
        for item in SampleDataCatalog.items {
            let name = item.name.english
            #expect(rooms.contains(item.room), "\(name): unknown room \(item.room)")
            #expect(item.brand.map(brands.contains) ?? true, "\(name): unknown brand \(item.brand ?? "")")
            #expect(categories.contains(item.category), "\(name): unknown category \(item.category)")
            #expect(owners.contains(item.owner), "\(name): unknown owner \(item.owner)")
        }
        // Names must be unique in both languages, as loading skips names that already exist.
        #expect(Set(SampleDataCatalog.items.map(\.name.english)).count == SampleDataCatalog.items.count)
        #expect(Set(SampleDataCatalog.items.map(\.name.german)).count == SampleDataCatalog.items.count)
        #expect(Set(SampleDataCatalog.rooms.map(\.name.german)).count == SampleDataCatalog.rooms.count)
        #expect(Set(SampleDataCatalog.categories.map(\.name.german)).count == SampleDataCatalog.categories.count)
    }

    @Test("Every SF Symbol used by the catalog exists")
    func symbolsExist() {
        let symbols = SampleDataCatalog.rooms.map(\.symbol) + SampleDataCatalog.brands.map(\.symbol)
            + SampleDataCatalog.categories.map(\.symbol) + SampleDataCatalog.items.map(\.symbol)
        for symbol in Set(symbols) {
            #expect(UIImage(systemName: symbol) != nil, "Missing SF Symbol \(symbol)")
        }
    }

    @Test("In German, rooms, categories, items and remarks are German; brands stay the same")
    func german() throws {
        SampleDataGenerator.generate(in: store.context, language: .german)
        let rooms = Set(try store.fetchAll(Room.self).map(\.name))
        #expect(rooms.contains("Wohnzimmer") && rooms.contains("Keller"))
        #expect(!rooms.contains("Living Room"))
        #expect(try store.fetchAll(ItemCategory.self).contains { $0.name == "Haushaltsgeräte" })
        #expect(try store.fetchAll(Brand.self).contains { $0.name == "Miele" })
        let machine = try #require(try store.items().first { $0.name == "Waschmaschine" })
        #expect(machine.room?.name == "Keller")
        #expect(machine.attachments?.first?.title == "Typenschild")
    }

    @Test("The household shows every state: quantities, lent, gone, receipts, type plates and gaps")
    func variety() throws {
        SampleDataGenerator.generate(in: store.context, language: .english)
        let items = try store.items()
        #expect(items.contains { $0.quantity > 1 })
        #expect(items.contains { $0.isLent && $0.isReturnOverdue() })
        #expect(items.contains { $0.isLent && !$0.isReturnOverdue() })
        #expect(Set(items.compactMap(\.disposal)) == Set(ItemDisposal.allCases))
        #expect(items.contains { $0.brand == nil })
        #expect(items.contains { $0.imageData == nil })
        #expect(items.contains { $0.purchaseDate == nil })
        let now = Date.now
        let ends = items.filter(\.isInStock).compactMap(\.warrantyEnd)
        #expect(ends.contains { $0 < now })
        #expect(ends.contains { $0 > now && $0 < now.addingTimeInterval(90 * 24 * 60 * 60) })
        #expect(ends.contains { $0 > now.addingTimeInterval(365 * 24 * 60 * 60) })
        #expect(try store.fetchAll(Room.self).allSatisfy { $0.symbolColor != nil })
    }

    @Test("Receipts are one-page PDFs that say they are samples, type plates are JPEG photos")
    func documents() throws {
        SampleDataGenerator.generate(in: store.context, language: .english)
        let items = try store.items()
        let withReceipt = items.filter { $0.pdfData != nil }
        #expect(withReceipt.count == SampleDataCatalog.items.filter(\.hasReceipt).count)
        let receiptData = try #require(withReceipt.first?.pdfData)
        let receipt = try #require(PDFDocument(data: receiptData))
        #expect(receipt.pageCount == 1)
        // The note wraps onto two lines, so compare the words, not the line breaks.
        let text = (receipt.string ?? "").split(whereSeparator: \.isWhitespace).joined(separator: " ")
        #expect(text.contains("not a real purchase"), "Receipt text: \(text)")

        let plates = items.flatMap(\.sortedAttachments)
        #expect(plates.count == SampleDataCatalog.items.filter(\.hasTypePlate).count)
        #expect(plates.allSatisfy { $0.attachmentKind == .photo && $0.data?.starts(with: [0xFF, 0xD8]) == true })
    }

    @Test("Items get a 400 × 400 JPEG rendered from their symbol")
    func renderedImages() throws {
        SampleDataGenerator.generate(in: store.context)
        let item = try #require(try store.items().first { $0.imageData != nil })
        let data = try #require(item.imageData)
        let image = try #require(UIImage(data: data))

        #expect(data.starts(with: [0xFF, 0xD8]))  // JPEG signature
        #expect(image.size.width * image.scale == 400)
        #expect(image.size.height * image.scale == 400)
    }

    @Test("Rendered images are square-cornered: the corner has the same colour as the top edge")
    func squareCorners() throws {
        SampleDataGenerator.generate(in: store.context)
        let data = try #require(try store.items().first { $0.imageData != nil }?.imageData)
        let cgImage = try #require(UIImage(data: data)?.cgImage)

        let corner = try pixel(of: cgImage, column: 0, row: 0)
        let topCenter = try pixel(of: cgImage, column: cgImage.width / 2, row: 0)
        let difference = zip(corner, topCenter).map { abs(Int($0) - Int($1)) }.max() ?? 0

        // A rounded tile leaves the corner dark (JPEG has no transparency); the gradient
        // runs top to bottom, so along the top edge the colour should barely change.
        #expect(difference <= 24, "Corner \(corner) differs from top edge \(topCenter)")
    }

    /// The RGB value of the pixel in `column` and `row`, counted from the top-left.
    private func pixel(of image: CGImage, column: Int, row: Int) throws -> [UInt8] {
        var rgba: [UInt8] = [0, 0, 0, 0]
        let context = try #require(CGContext(
            data: &rgba, width: 1, height: 1, bitsPerComponent: 8, bytesPerRow: 4,
            space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
        ))
        let origin = CGPoint(x: -column, y: row + 1 - image.height)
        context.draw(image, in: CGRect(origin: origin, size: CGSize(width: image.width, height: image.height)))
        return Array(rgba.prefix(3))
    }
}
