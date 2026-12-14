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
        "dateAdded", "roomName", "brandName", "categoryName", "ownerName"
    ].joined(separator: ",")

    /// Quotes a field if it contains a comma, a double quote or a line break; inner quotes are doubled.
    static func escape(_ field: String) -> String {
        guard field.contains(",") || field.contains("\"") || field.contains("\n") else {
            return field
        }
        return "\"" + field.replacing("\"", with: "\"\"") + "\""
    }

    /// Splits a CSV document into lines, normalising line endings and dropping blank lines and a leading UTF-8 BOM.
    static func lines(of csv: String) -> [String] {
        var lines = csv
            .replacing("\r\n", with: "\n")
            .replacing("\r", with: "\n")
            .components(separatedBy: "\n")
            .filter { !$0.trimmingCharacters(in: .whitespaces).isEmpty }
        if let first = lines.first, first.hasPrefix("\u{FEFF}") {
            lines[0] = String(first.dropFirst())
        }
        return lines
    }

    /// Splits one CSV line into its fields, honouring quoted fields and escaped (`""`) quotes.
    static func parseRow(_ row: String) -> [String] {
        var fields: [String] = []
        var current = ""
        var inQuotes = false
        var idx = row.startIndex

        while idx < row.endIndex {
            let character = row[idx]
            if inQuotes {
                if character == "\"" {
                    let next = row.index(after: idx)
                    if next < row.endIndex && row[next] == "\"" {
                        current.append("\"")   // escaped double-quote
                        idx = row.index(after: next)
                        continue
                    }
                    inQuotes = false
                } else {
                    current.append(character)
                }
            } else {
                switch character {
                case "\"": inQuotes = true
                case ",":  fields.append(current); current = ""
                case "\r": break   // skip bare CR
                default:   current.append(character)
                }
            }
            idx = row.index(after: idx)
        }
        fields.append(current)
        return fields
    }
}
