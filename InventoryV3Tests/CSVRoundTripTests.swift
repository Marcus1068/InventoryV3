//
//  CSVRoundTripTests.swift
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

import Foundation
import SwiftData
import Testing
@testable import InventoryV3

@Suite("CSV export and re-import")
struct CSVRoundTripTests {
    let viewModel = ExportImportViewModel()

    /// Fills a fresh store via `configure`, exports it as CSV and imports that CSV into a second fresh store.
    private func roundTrip(
        _ configure: (ModelContext) -> Void
    ) throws -> (result: ImportResult, target: TestModelStore) {
        let source = try TestModelStore()
        configure(source.context)
        let csv = viewModel.buildCSV(from: try source.items())

        let target = try TestModelStore()
        let result = viewModel.parseAndInsert(csv: csv, into: target.context)
        return (result, target)
    }

    @Test("All exported fields survive an import")
    func fieldsSurvive() throws {
        let date = try Date("2025-11-02T08:30:00Z", strategy: .iso8601)
        let purchased = try Date("2025-10-28T00:00:00Z", strategy: .iso8601)
        let (result, target) = try roundTrip { context in
            let room = Room()
            room.name = "Living Room"
            let owner = Owner()
            owner.name = "Anna"
            let item = InventoryItem()
            item.name = "Sony Bravia 55\""
            item.price = 899.99
            item.quantity = 3
            item.remark = "OLED, bedroom TV"
            item.serialNumber = "SN7EFGH5678"
            item.warrantyMonths = 24
            item.dateAdded = date
            item.purchaseDate = purchased
            item.room = room
            item.owner = owner
            context.insert(item)
        }

        #expect(result.imported == 1)
        #expect(result.errors.isEmpty)
        let item = try #require(try target.items().first)
        #expect(item.name == "Sony Bravia 55\"")
        #expect(item.price == 899.99)
        #expect(item.quantity == 3)
        #expect(item.remark == "OLED, bedroom TV")
        #expect(item.serialNumber == "SN7EFGH5678")
        #expect(item.warrantyMonths == 24)
        #expect(item.dateAdded == date)
        #expect(item.purchaseDate == purchased)
        #expect(item.room?.name == "Living Room")
        #expect(item.owner?.name == "Anna")
        #expect(item.brand == nil)
    }

    @Test("Lending and disposal survive an import")
    func statusSurvives() throws {
        let lentDate = try Date("2026-11-01T00:00:00Z", strategy: .iso8601)
        let returnDate = try Date("2026-12-24T00:00:00Z", strategy: .iso8601)
        let soldDate = try Date("2026-10-05T00:00:00Z", strategy: .iso8601)
        let (result, target) = try roundTrip { context in
            let drill = InventoryItem()
            drill.name = "Drill"
            drill.lentTo = "Tom"
            drill.lentDate = lentDate
            drill.returnDate = returnDate
            context.insert(drill)
            let bike = InventoryItem()
            bike.name = "Bike"
            bike.disposal = .sold
            bike.disposalDate = soldDate
            bike.salePrice = 150
            context.insert(bike)
        }

        #expect(result.imported == 2)
        let items = try target.items()
        let bike = try #require(items.first { $0.name == "Bike" })
        let drill = try #require(items.first { $0.name == "Drill" })
        #expect(drill.lentTo == "Tom")
        #expect(drill.lentDate == lentDate)
        #expect(drill.returnDate == returnDate)
        #expect(drill.disposal == nil)
        #expect(bike.disposal == .sold)
        #expect(bike.disposalDate == soldDate)
        #expect(bike.salePrice == 150)
        #expect(bike.lentTo.isEmpty)
    }

    @Test("The full sample data set survives an export and re-import")
    func sampleDataRoundTrip() throws {
        let (result, target) = try roundTrip { SampleDataGenerator.generate(in: $0) }
        #expect(result.imported == SampleDataCatalog.items.count)
        #expect(result.skipped == 0)
        #expect(result.errors.isEmpty)
        #expect(try target.fetchAll(Room.self).count == Set(SampleDataCatalog.items.map(\.room)).count)
    }

    @Test("Remarks containing line breaks survive an import")
    func multilineRemark() throws {
        let (result, target) = try roundTrip { context in
            let item = InventoryItem()
            item.name = "Desk"
            item.remark = "Line 1\nLine 2, with comma"
            context.insert(item)
            let chair = InventoryItem()
            chair.name = "Chair"
            context.insert(chair)
        }
        #expect(result.imported == 2)
        #expect(result.errors.isEmpty)
        #expect(try target.items().first { $0.name == "Desk" }?.remark == "Line 1\nLine 2, with comma")
    }
}
