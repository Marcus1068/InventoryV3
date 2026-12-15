//
//  CSVFormat.swift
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

import Foundation

/// Low-level CSV reading and writing used by the inventory import/export (RFC 4180 style).
enum CSVFormat {

    /// Column header written on export and understood on import.
    static let header = [
        "name", "price", "remark", "serialNumber", "warrantyMonths",
        "dateAdded", "roomName", "brandName", "categoryName", "ownerName", "purchaseDate",
        "lentTo", "lentDate", "returnDate", "disposal", "disposalDate", "salePrice",
        "quantity"
    ].joined(separator: ",")

    /// Quotes a field if it contains a comma, a double quote or a line break; inner quotes are doubled.
    static func escape(_ field: String) -> String {
        let needsQuotes = field.contains(",") || field.contains("\"")
            || field.contains("\n") || field.contains("\r")
        guard needsQuotes else { return field }
        return "\"" + field.replacing("\"", with: "\"\"") + "\""
    }

    /// Parses a CSV document into records (rows of fields).
    ///
    /// Quoted fields may contain commas, escaped quotes (`""`) and line breaks. LF, CRLF and CR all end a
    /// record; line breaks inside quoted fields are normalised to LF. A leading UTF-8 byte order mark and
    /// blank lines are ignored.
    static func records(in csv: String) -> [[String]] {
        var scalars = Substring(csv).unicodeScalars
        if scalars.first == "\u{FEFF}" {
            scalars.removeFirst()
        }
        var parser = CSVRecordParser()
        for scalar in scalars {
            parser.consume(scalar)
        }
        return parser.finish().filter { !isBlank($0) }
    }

    private static func isBlank(_ record: [String]) -> Bool {
        record.count == 1 && record[0].trimmingCharacters(in: .whitespaces).isEmpty
    }
}
