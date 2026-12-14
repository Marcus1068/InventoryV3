//
//  InventoryItemDuplicateTests.swift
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
import Testing
@testable import InventoryV3

@Suite("Duplicating an item")
struct InventoryItemDuplicateTests {
    let store: TestModelStore

    init() throws {
        store = try TestModelStore()
    }

    @Test("The copy keeps fields and relationships, with a new name, no serial number and today's date")
    func duplicate() throws {
        let office = store.room("Office")
        let anna = store.owner("Anna")
        let original = store.item("MacBook Pro", price: 2499, room: office, owner: anna)
        original.remark = "Work laptop"
        original.serialNumber = "C02XG1"
        original.warrantyMonths = 24
        original.dateAdded = try Date("2025-01-15T12:00:00Z", strategy: .iso8601)
        original.imageData = Data([1, 2, 3])
        original.pdfData = Data([4, 5])

        let copy = original.duplicate(in: store.context)

        #expect(copy !== original)
        #expect(copy.name == "MacBook Pro Copy")
        #expect(copy.price == 2499)
        #expect(copy.remark == "Work laptop")
        #expect(copy.serialNumber.isEmpty)
        #expect(copy.warrantyMonths == 24)
        #expect(Calendar.current.isDateInToday(copy.dateAdded))
        #expect(copy.imageData == original.imageData)
        #expect(copy.pdfData == original.pdfData)
        #expect(copy.room === office)
        #expect(copy.owner === anna)
        #expect(copy.id != original.id)
        #expect(try store.items().count == 2)
        #expect(office.items?.count == 2)
    }
}
