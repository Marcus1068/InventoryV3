//
//  CSVImportTests.swift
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

@Suite("CSV import")
struct CSVImportTests {
    let store: TestModelStore
    let viewModel = ExportImportViewModel()

    init() throws {
        store = try TestModelStore()
    }

    /// Imports the given lines, joined with line feeds, into the test store.
    private func importCSV(_ lines: String...) -> ImportResult {
        viewModel.parseAndInsert(csv: lines.joined(separator: "\n"), into: store.context)
    }

    // MARK: - Invalid input

    @Test("An empty file reports an error")
    func emptyFile() {
        let result = importCSV("", "   ")
        #expect(result.imported == 0)
        #expect(result.errors == ["File is empty."])
    }

    @Test("A header without a name column reports an error and imports nothing")
    func missingNameColumn() throws {
        let result = importCSV("price,remark", "10,x")
        #expect(result.imported == 0)
        #expect(result.errors.count == 1)
        #expect(try store.items().isEmpty)
    }

    @Test("Rows too short to contain a name are reported with their row number")
    func shortRow() {
        let result = importCSV("price,name", "10,TV", "20")
        #expect(result.imported == 1)
        #expect(result.errors == ["Row 3: too few columns, skipped."])
    }

    @Test("Windows line endings and a byte order mark are accepted")
    func windowsFile() throws {
        let csv = "\u{FEFF}name,remark\r\nDesk,\"Line 1\r\nLine 2\"\r\nChair,\r\n"
        let result = viewModel.parseAndInsert(csv: csv, into: store.context)
        #expect(result.imported == 2)
        #expect(result.errors.isEmpty)
        #expect(try store.items().first { $0.name == "Desk" }?.remark == "Line 1\nLine 2")
    }

    // MARK: - Field mapping

    @Test("All scalar fields are imported")
    func scalarFields() throws {
        let result = importCSV(
            CSVFormat.header,
            "MacBook Pro,2499.5,\"Work laptop, M4\",C02XG1,24,2026-03-09T10:15:00Z,,,,"
        )
        #expect(result.imported == 1)

        let item = try #require(try store.items().first)
        #expect(item.name == "MacBook Pro")
        #expect(item.price == 2499.5)
        #expect(item.remark == "Work laptop, M4")
        #expect(item.serialNumber == "C02XG1")
        #expect(item.warrantyMonths == 24)
        #expect(item.dateAdded == (try Date("2026-03-09T10:15:00Z", strategy: .iso8601)))
        #expect(item.room == nil)
        #expect(item.owner == nil)
    }

    @Test("Only the name column is required; invalid numbers fall back to zero")
    func minimalAndInvalidValues() throws {
        let result = importCSV("name,price,warrantyMonths", "Lamp,cheap,forever", "Chair")
        #expect(result.imported == 2)
        #expect(result.errors.isEmpty)

        let lamp = try #require(try store.items().first { $0.name == "Lamp" })
        #expect(lamp.price == 0)
        #expect(lamp.warrantyMonths == 0)
    }

    // MARK: - Relationships

    @Test("Missing rooms, brands, categories and owners are created once and shared")
    func createsRelatedEntitiesOnce() throws {
        let result = importCSV(
            "name,roomName,brandName,categoryName,ownerName",
            "TV,Living Room,Sony,Electronics,Anna",
            "Speaker,Living Room,Sony,Electronics,Anna"
        )
        #expect(result.imported == 2)
        #expect(try store.fetchAll(Room.self).count == 1)
        #expect(try store.fetchAll(Brand.self).count == 1)
        #expect(try store.fetchAll(ItemCategory.self).count == 1)
        #expect(try store.fetchAll(Owner.self).count == 1)

        let items = try store.items()
        #expect(items.allSatisfy { $0.room?.name == "Living Room" && $0.owner?.name == "Anna" })
        #expect(items[0].room === items[1].room)
    }

    @Test("Existing entities are reused instead of duplicated")
    func reusesExistingEntities() throws {
        let kitchen = Room()
        kitchen.name = "Kitchen"
        store.context.insert(kitchen)

        _ = importCSV("name,roomName", "Toaster,Kitchen")

        #expect(try store.fetchAll(Room.self).count == 1)
        #expect(try store.items().first?.room === kitchen)
    }

    @Test("Existing entities are matched ignoring case and surrounding whitespace")
    func matchesExistingEntitiesIgnoringCase() throws {
        let kitchen = Room()
        kitchen.name = "Kitchen"
        store.context.insert(kitchen)
        let anna = Owner()
        anna.name = "Anna"
        store.context.insert(anna)

        let result = importCSV(
            "name,roomName,ownerName",
            "Toaster,kitchen,ANNA",
            "Kettle,KITCHEN,anna",
            "Blender, Kitchen ,Anna "
        )

        #expect(result.imported == 3)
        #expect(try store.fetchAll(Room.self).map(\.name) == ["Kitchen"])
        #expect(try store.fetchAll(Owner.self).map(\.name) == ["Anna"])
        #expect(try store.items().allSatisfy { $0.room === kitchen && $0.owner === anna })
    }

    @Test("New entities differing only in case are created once, with the first spelling")
    func createsOneEntityPerCaseInsensitiveName() throws {
        _ = importCSV(
            "name,brandName,categoryName",
            "TV, Sony ,electronics",
            "Radio,SONY,Electronics"
        )

        #expect(try store.fetchAll(Brand.self).map(\.name) == ["Sony"])
        #expect(try store.fetchAll(ItemCategory.self).map(\.name) == ["electronics"])
    }

    @Test("Whitespace-only relationship fields leave the relationship unset")
    func whitespaceOnlyRelationshipFields() throws {
        _ = importCSV("name,roomName", "Lamp,   ")
        #expect(try store.fetchAll(Room.self).isEmpty)
    }

    @Test("Empty relationship fields leave the relationship unset")
    func emptyRelationshipFields() throws {
        _ = importCSV("name,roomName,ownerName", "Lamp,,")
        #expect(try store.items().first?.room == nil)
        #expect(try store.fetchAll(Room.self).isEmpty)
        #expect(try store.fetchAll(Owner.self).isEmpty)
    }

    // MARK: - Duplicates

    @Test("Rows duplicating an earlier row of the same file are skipped")
    func skipsDuplicatesWithinFile() {
        let result = importCSV(
            "name,serialNumber,roomName",
            "TV,SN1,Living Room",
            "Other name,sn1,Bedroom",   // same serial number, different case
            "Lamp,,Office",
            "LAMP,,office"              // same name and room, different case
        )
        #expect(result.imported == 2)
        #expect(result.skipped == 2)
    }

    @Test("Rows matching items already in the store are skipped")
    func skipsExistingItems() throws {
        _ = importCSV("name,serialNumber", "TV,SN1")
        let second = importCSV("name,serialNumber", "TV,SN1", "Radio,SN2")
        #expect(second.imported == 1)
        #expect(second.skipped == 1)
        #expect(try store.items().count == 2)
    }

    @Test("Duplicates are detected despite differing case and whitespace in the room name")
    func skipsDuplicatesWithWhitespace() {
        _ = importCSV("name,roomName", "Lamp,Office")
        let result = importCSV("name,roomName", "lamp, office ")
        #expect(result.imported == 0)
        #expect(result.skipped == 1)
    }

    @Test("The same name in different rooms counts as different items")
    func sameNameDifferentRoom() {
        let result = importCSV("name,roomName", "Lamp,Office", "Lamp,Bedroom")
        #expect(result.imported == 2)
        #expect(result.skipped == 0)
    }

    @Test("The dedup key prefers the serial number, otherwise name and room", arguments: [
        ("TV", "SN-1", "Office", "s:sn-1"),
        ("TV", "", "Office", "n:tv|r:office"),
        ("TV", "", "", "n:tv|r:"),
        (" TV ", "  ", " Office ", "n:tv|r:office"),
        ("TV", " SN-1 ", "", "s:sn-1")
    ])
    func dedupKey(name: String, serial: String, room: String, expected: String) {
        #expect(ExportImportViewModel.dedupKey(name: name, serialNumber: serial, roomName: room) == expected)
    }
}
