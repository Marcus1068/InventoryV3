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
        let result = SampleDataGenerator.generate(in: store.context)

        let supportingCount = SampleDataCatalog.rooms.count + SampleDataCatalog.brands.count
            + SampleDataCatalog.categories.count + SampleDataCatalog.owners.count
        #expect(result.itemsInserted == SampleDataCatalog.items.count)
        #expect(result.itemsSkipped == 0)
        #expect(result.supportingInserted == supportingCount)
        #expect(try store.items().count == SampleDataCatalog.items.count)
        #expect(try store.items().allSatisfy { $0.room != nil && $0.brand != nil && $0.owner != nil })
    }

    @Test("Generating twice adds nothing the second time")
    func generateTwice() throws {
        SampleDataGenerator.generate(in: store.context)
        let second = SampleDataGenerator.generate(in: store.context)

        #expect(second.nothingAdded)
        #expect(second.itemsSkipped == SampleDataCatalog.items.count)
        #expect(try store.items().count == SampleDataCatalog.items.count)
        #expect(try store.fetchAll(Room.self).count == SampleDataCatalog.rooms.count)
    }

    @Test("Existing entities are reused, matched ignoring case")
    func reusesExistingEntities() throws {
        let office = store.room("office")
        store.item("MACBOOK PRO")

        let result = SampleDataGenerator.generate(in: store.context)

        #expect(result.itemsSkipped == 1)
        #expect(try store.fetchAll(Room.self).count == SampleDataCatalog.rooms.count)
        #expect(try store.items().contains { $0.room === office })
    }

    @Test("Every catalog item references entities that exist in the catalog")
    func catalogIsConsistent() {
        let rooms = Set(SampleDataCatalog.rooms.map(\.name))
        let brands = Set(SampleDataCatalog.brands.map(\.name))
        let categories = Set(SampleDataCatalog.categories.map(\.name))
        let owners = Set(SampleDataCatalog.owners)
        for item in SampleDataCatalog.items {
            #expect(rooms.contains(item.room), "\(item.name): unknown room \(item.room)")
            #expect(brands.contains(item.brand), "\(item.name): unknown brand \(item.brand)")
            #expect(categories.contains(item.category), "\(item.name): unknown category \(item.category)")
            #expect(owners.contains(item.owner), "\(item.name): unknown owner \(item.owner)")
        }
        #expect(Set(SampleDataCatalog.items.map(\.name)).count == SampleDataCatalog.items.count)
    }

    @Test("Every SF Symbol used by the catalog exists")
    func symbolsExist() {
        let symbols = SampleDataCatalog.rooms.map(\.symbol) + SampleDataCatalog.brands.map(\.symbol)
            + SampleDataCatalog.categories.map(\.symbol) + SampleDataCatalog.items.map(\.symbol)
        for symbol in Set(symbols) {
            #expect(UIImage(systemName: symbol) != nil, "Missing SF Symbol \(symbol)")
        }
    }

    @Test("Items get a 400 × 400 JPEG rendered from their symbol")
    func renderedImages() throws {
        SampleDataGenerator.generate(in: store.context)
        let item = try #require(try store.items().first)
        let data = try #require(item.imageData)
        let image = try #require(UIImage(data: data))

        #expect(data.starts(with: [0xFF, 0xD8]))  // JPEG signature
        #expect(image.size.width * image.scale == 400)
        #expect(image.size.height * image.scale == 400)
    }

    @Test("Rendered images are square-cornered: the corner has the same colour as the top edge")
    func squareCorners() throws {
        SampleDataGenerator.generate(in: store.context)
        let data = try #require(try store.items().first?.imageData)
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
