//
//  ExportImportViewModel.swift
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
import SwiftData

// MARK: - View model

@Observable
final class ExportImportViewModel {

    var isExporting = false
    var csvContent: String?
    var isImporting = false
    var importResult: ImportResult?
    var importError: String?

    // MARK: - Export

    func exportCSV(items: [InventoryItem]) async {
        isExporting = true
        defer { isExporting = false }
        csvContent = buildCSV(from: items)
    }

    private func buildCSV(from items: [InventoryItem]) -> String {
        let header = "name,price,remark,serialNumber,warrantyMonths,dateAdded,roomName,brandName,categoryName,ownerName"
        let rows = items.map { item in
            [
                item.name,
                String(item.price),
                item.remark,
                item.serialNumber,
                String(item.warrantyMonths),
                item.dateAdded.formatted(.iso8601),
                item.room?.name     ?? "",
                item.brand?.name    ?? "",
                item.category?.name ?? "",
                item.owner?.name    ?? ""
            ]
            .map(csvEscape)
            .joined(separator: ",")
        }
        return ([header] + rows).joined(separator: "\n")
    }

    private func csvEscape(_ field: String) -> String {
        guard field.contains(",") || field.contains("\"") || field.contains("\n") else {
            return field
        }
        return "\"" + field.replacing("\"", with: "\"\"") + "\""
    }

    // MARK: - Import

    func importCSV(from url: URL, context: ModelContext) async {
        isImporting = true
        importResult = nil
        importError = nil
        defer { isImporting = false }

        let accessed = url.startAccessingSecurityScopedResource()
        defer { if accessed { url.stopAccessingSecurityScopedResource() } }

        guard let content = try? String(contentsOf: url, encoding: .utf8) else {
            importError = "Could not read the file. Make sure it is a valid UTF-8 CSV."
            return
        }

        importResult = parseAndInsert(csv: content, into: context)
    }

    private func parseAndInsert(csv: String, into context: ModelContext) -> ImportResult {
        var lines = normalisedLines(of: csv)
        guard !lines.isEmpty else {
            return ImportResult(imported: 0, skipped: 0, errors: ["File is empty."])
        }

        let header = parseCSVRow(lines.removeFirst())
            .map { $0.trimmingCharacters(in: .whitespaces) }
        guard let columns = CSVImportColumns(header: header) else {
            return ImportResult(imported: 0, skipped: 0, errors: ["Missing required 'name' column in header."])
        }

        var relatedEntities = CSVRelatedEntityCache(context: context)

        // Dedup keys of all existing items; new rows are added too, so duplicates within the file are skipped.
        let existingItems = (try? context.fetch(FetchDescriptor<InventoryItem>())) ?? []
        var seen = Set(existingItems.map {
            dedupKey(name: $0.name, serialNumber: $0.serialNumber, roomName: $0.room?.name ?? "")
        })

        var imported = 0
        var skipped = 0
        var errors: [String] = []

        for (offset, line) in lines.enumerated() {
            let fields = parseCSVRow(line)
            guard fields.count > columns.name else {
                errors.append("Row \(offset + 2): too few columns, skipped.")
                continue
            }

            let key = dedupKey(
                name: fields[columns.name],
                serialNumber: columns.value(at: columns.serialNumber, in: fields),
                roomName: columns.value(at: columns.roomName, in: fields)
            )
            guard seen.insert(key).inserted else {
                skipped += 1
                continue
            }

            let item = makeItem(from: fields, columns: columns)
            item.room = relatedEntities.room(named: columns.value(at: columns.roomName, in: fields), in: context)
            item.brand = relatedEntities.brand(named: columns.value(at: columns.brandName, in: fields), in: context)
            item.category = relatedEntities.category(
                named: columns.value(at: columns.categoryName, in: fields), in: context
            )
            item.owner = relatedEntities.owner(named: columns.value(at: columns.ownerName, in: fields), in: context)
            context.insert(item)
            imported += 1
        }

        return ImportResult(imported: imported, skipped: skipped, errors: errors)
    }

    /// Splits the CSV into lines, normalising line endings, dropping blank lines and a leading UTF-8 BOM.
    private func normalisedLines(of csv: String) -> [String] {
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

    /// Creates an item from the row's scalar fields; relationships are assigned by the caller.
    private func makeItem(from fields: [String], columns: CSVImportColumns) -> InventoryItem {
        let item = InventoryItem()
        item.name = fields[columns.name]
        item.price = Double(columns.value(at: columns.price, in: fields)) ?? 0
        item.remark = columns.value(at: columns.remark, in: fields)
        item.serialNumber = columns.value(at: columns.serialNumber, in: fields)
        item.warrantyMonths = Int(columns.value(at: columns.warrantyMonths, in: fields)) ?? 0
        let date = columns.value(at: columns.dateAdded, in: fields)
        if !date.isEmpty {
            item.dateAdded = (try? Date(date, strategy: .iso8601)) ?? .now
        }
        return item
    }

    /// Produces a stable deduplication key for an inventory item.
    /// Serial number (if present) is treated as a globally unique identifier;
    /// otherwise name + room are combined (case-insensitive).
    private func dedupKey(name: String, serialNumber: String, roomName: String) -> String {
        if !serialNumber.isEmpty {
            return "s:\(serialNumber.lowercased())"
        }
        return "n:\(name.lowercased())|r:\(roomName.lowercased())"
    }

    // MARK: - RFC 4180 CSV row parser

    private func parseCSVRow(_ row: String) -> [String] {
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
