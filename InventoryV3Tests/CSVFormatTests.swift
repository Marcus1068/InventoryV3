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
        ("line 1\nline 2", "\"line 1\nline 2\""),
        ("line 1\rline 2", "\"line 1\rline 2\"")
    ])
    func escapeQuotesSpecialFields(input: String, expected: String) {
        #expect(CSVFormat.escape(input) == expected)
    }

    // MARK: - Parsing fields

    @Test("A simple record is split at commas")
    func parseSimpleRecord() {
        #expect(CSVFormat.records(in: "a,b,c") == [["a", "b", "c"]])
    }

    @Test("Empty fields are preserved, including a trailing one")
    func parseEmptyFields() {
        #expect(CSVFormat.records(in: "a,,c") == [["a", "", "c"]])
        #expect(CSVFormat.records(in: "a,b,") == [["a", "b", ""]])
        #expect(CSVFormat.records(in: ",,") == [["", "", ""]])
    }

    @Test("Quoted fields may contain commas and escaped quotes")
    func parseQuotedFields() {
        #expect(CSVFormat.records(in: "\"Smith, John\",42") == [["Smith, John", "42"]])
        #expect(CSVFormat.records(in: "\"65\"\" TV\",x") == [["65\" TV", "x"]])
        #expect(CSVFormat.records(in: "\"\",x") == [["", "x"]])
    }

    @Test("Escaping and then parsing returns the original fields")
    func escapeParseRoundTrip() {
        let fields = ["plain", "with, comma", "with \"quotes\"", "", "ä ö ü — €", "two\nlines"]
        let row = fields.map { CSVFormat.escape($0) }.joined(separator: ",")
        #expect(CSVFormat.records(in: row) == [fields])
    }

    // MARK: - Records

    @Test("LF, CRLF and CR all end a record")
    func recordSeparators() {
        #expect(CSVFormat.records(in: "a\r\nb\rc\nd") == [["a"], ["b"], ["c"], ["d"]])
    }

    @Test("Line breaks inside quoted fields belong to the field and are normalised to LF")
    func lineBreaksInQuotedFields() {
        #expect(CSVFormat.records(in: "\"Line 1\nLine 2\",x\ny,z") == [["Line 1\nLine 2", "x"], ["y", "z"]])
        #expect(CSVFormat.records(in: "\"a\r\nb\",\"c\rd\"") == [["a\nb", "c\nd"]])
    }

    @Test("Blank and whitespace-only lines are ignored")
    func blankLinesIgnored() {
        #expect(CSVFormat.records(in: "a\n\n   \nb\n") == [["a"], ["b"]])
        #expect(CSVFormat.records(in: "a\r\n\r\nb\r\n") == [["a"], ["b"]])
        #expect(CSVFormat.records(in: "").isEmpty)
    }

    @Test("A leading UTF-8 byte order mark is removed")
    func stripsBOM() {
        #expect(CSVFormat.records(in: "\u{FEFF}name,price\nx,1") == [["name", "price"], ["x", "1"]])
    }

    @Test("An unterminated quoted field runs to the end of the document")
    func unterminatedQuote() {
        #expect(CSVFormat.records(in: "a,\"b\nc") == [["a", "b\nc"]])
    }

    // MARK: - Header

    @Test("The export header contains every importable column")
    func headerColumns() throws {
        let header = try #require(CSVFormat.records(in: CSVFormat.header).first)
        #expect(header.count == 18)
        let columns = try #require(CSVImportColumns(header: header))
        #expect(columns.ownerName == 9)
        #expect(columns.purchaseDate == 10)
        #expect(columns.lentTo == 11)
        #expect(columns.salePrice == 16)
        #expect(columns.quantity == 17)
    }
}
