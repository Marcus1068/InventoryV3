//
//  CSVImportColumnsTests.swift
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

import Testing
@testable import InventoryV3

@Suite("CSV import columns")
struct CSVImportColumnsTests {

    @Test("A header without a name column is rejected")
    func missingNameColumn() {
        #expect(CSVImportColumns(header: ["price", "remark"]) == nil)
        #expect(CSVImportColumns(header: []) == nil)
    }

    @Test("Column names are case-sensitive")
    func caseSensitiveHeader() {
        #expect(CSVImportColumns(header: ["Name"]) == nil)
    }

    @Test("Columns are found in any order; absent ones are nil")
    func columnsInAnyOrder() throws {
        let columns = try #require(CSVImportColumns(header: ["roomName", "price", "name"]))
        #expect(columns.name == 2)
        #expect(columns.price == 1)
        #expect(columns.roomName == 0)
        #expect(columns.remark == nil)
        #expect(columns.ownerName == nil)
    }

    @Test("value(at:in:) returns the field, or an empty string for absent columns and short rows")
    func valueLookup() throws {
        let columns = try #require(CSVImportColumns(header: ["name", "price", "remark"]))
        #expect(columns.value(at: columns.price, in: ["TV", "999"]) == "999")
        #expect(columns.value(at: columns.remark, in: ["TV", "999"]) == "")
        #expect(columns.value(at: columns.ownerName, in: ["TV", "999", "x"]) == "")
    }
}
