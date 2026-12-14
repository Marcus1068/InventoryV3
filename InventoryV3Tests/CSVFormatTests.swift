//
//  CSVFormatTests.swift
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

@Suite("CSV format")
struct CSVFormatTests {

    // MARK: - Escaping

    @Test("Plain fields are written unquoted")
    func escapeLeavesPlainFieldUntouched() {
        #expect(CSVFormat.escape("MacBook Pro") == "MacBook Pro")
        #expect(CSVFormat.escape("") == "")
    }

    @Test("Fields with commas, quotes or line breaks are quoted", arguments: [
        ("a,b", "\"a,b\""),
        ("65\" TV", "\"65\"\" TV\""),
        ("line 1\nline 2", "\"line 1\nline 2\"")
    ])
    func escapeQuotesSpecialFields(input: String, expected: String) {
        #expect(CSVFormat.escape(input) == expected)
    }

    // MARK: - Row parsing

    @Test("A simple row is split at commas")
    func parseSimpleRow() {
        #expect(CSVFormat.parseRow("a,b,c") == ["a", "b", "c"])
    }

    @Test("Empty fields are preserved, including a trailing one")
    func parseEmptyFields() {
        #expect(CSVFormat.parseRow("a,,c") == ["a", "", "c"])
        #expect(CSVFormat.parseRow("a,b,") == ["a", "b", ""])
        #expect(CSVFormat.parseRow("") == [""])
    }

    @Test("Quoted fields may contain commas and escaped quotes")
    func parseQuotedFields() {
        #expect(CSVFormat.parseRow("\"Smith, John\",42") == ["Smith, John", "42"])
        #expect(CSVFormat.parseRow("\"65\"\" TV\",x") == ["65\" TV", "x"])
        #expect(CSVFormat.parseRow("\"\"") == [""])
    }

    @Test("Escaping and then parsing returns the original fields")
    func escapeParseRoundTrip() {
        let fields = ["plain", "with, comma", "with \"quotes\"", "", "ä ö ü — €"]
        let row = fields.map(CSVFormat.escape).joined(separator: ",")
        #expect(CSVFormat.parseRow(row) == fields)
    }

    // MARK: - Lines

    @Test("CRLF and CR line endings are normalised")
    func linesNormaliseLineEndings() {
        #expect(CSVFormat.lines(of: "a\r\nb\rc\nd") == ["a", "b", "c", "d"])
    }

    @Test("Blank and whitespace-only lines are dropped")
    func linesDropBlankLines() {
        #expect(CSVFormat.lines(of: "a\n\n   \nb\n") == ["a", "b"])
        #expect(CSVFormat.lines(of: "").isEmpty)
    }

    @Test("A leading UTF-8 byte order mark is removed")
    func linesStripBOM() {
        #expect(CSVFormat.lines(of: "\u{FEFF}name,price\nx,1") == ["name,price", "x,1"])
    }

    // MARK: - Header

    @Test("The export header contains every importable column")
    func headerColumns() throws {
        let header = CSVFormat.parseRow(CSVFormat.header)
        #expect(header.count == 10)
        let columns = try #require(CSVImportColumns(header: header))
        #expect(columns.ownerName == 9)
    }
}
