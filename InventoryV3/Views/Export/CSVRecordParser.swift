//
//  CSVRecordParser.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 09.03.26.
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

/// Incremental RFC 4180 style CSV parser, fed one Unicode scalar at a time.
/// Works on scalars rather than `Character`s because Swift treats CRLF as a single character.
struct CSVRecordParser {
    private var records: [[String]] = []
    private var fields: [String] = []
    private var field = String.UnicodeScalarView()
    private var inQuotes = false
    /// A quote was seen inside a quoted field; the next scalar decides between `""` and the closing quote.
    private var pendingQuote = false
    private var lastWasCR = false
    private var recordHasContent = false

    mutating func consume(_ scalar: Unicode.Scalar) {
        defer { lastWasCR = scalar == "\r" }

        if pendingQuote {
            pendingQuote = false
            if scalar == "\"" {
                field.append(scalar)  // escaped quote
                return
            }
            inQuotes = false
        }

        if inQuotes {
            consumeQuoted(scalar)
        } else {
            consumeUnquoted(scalar)
        }
    }

    /// Ends the last record, if any, and returns all records.
    mutating func finish() -> [[String]] {
        if recordHasContent {
            endRecord()
        }
        return records
    }

    // MARK: - Private

    private mutating func consumeQuoted(_ scalar: Unicode.Scalar) {
        switch scalar {
        case "\"": pendingQuote = true
        case "\r": field.append("\n")
        case "\n": if !lastWasCR { field.append("\n") }
        default: field.append(scalar)
        }
    }

    private mutating func consumeUnquoted(_ scalar: Unicode.Scalar) {
        switch scalar {
        case "\r":
            endRecord()
        case "\n":
            if !lastWasCR { endRecord() }
        case "\"":
            inQuotes = true
            recordHasContent = true
        case ",":
            fields.append(String(field))
            field = String.UnicodeScalarView()
            recordHasContent = true
        default:
            field.append(scalar)
            recordHasContent = true
        }
    }

    private mutating func endRecord() {
        fields.append(String(field))
        records.append(fields)
        fields = []
        field = String.UnicodeScalarView()
        recordHasContent = false
    }
}
