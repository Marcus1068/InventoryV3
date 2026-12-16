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

    /// Builds the CSV document for `items`, starting with `CSVFormat.header`.
    func buildCSV(from items: [InventoryItem]) -> String {
        let rows = items.map { item in
            let fields: [String] = [
                item.name,
                String(item.price),
                item.remark,
                item.serialNumber,
                String(item.warrantyMonths),
                item.dateAdded.formatted(.iso8601),
                item.room?.name     ?? "",
                item.brand?.name    ?? "",
                item.category?.name ?? "",
                item.owner?.name    ?? "",
                item.purchaseDate?.formatted(.iso8601) ?? "",
                item.lentTo,
                item.lentDate?.formatted(.iso8601) ?? "",
                item.returnDate?.formatted(.iso8601) ?? "",
                item.disposalKind ?? "",
                item.disposalDate?.formatted(.iso8601) ?? "",
                item.salePrice.map { String($0) } ?? "",
                String(item.pieces)
            ]
            return fields.map { CSVFormat.escape($0) }.joined(separator: ",")
        }
        return ([CSVFormat.header] + rows).joined(separator: "\n")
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
            importError = String(localized: "Could not read the file. Make sure it is a valid UTF-8 CSV.")
            return
        }

        importResult = parseAndInsert(csv: content, into: context)
        context.discardUndoHistory()
    }

    /// Parses `csv` and inserts every new item (plus any missing rooms, brands, categories and owners).
    /// Rows that duplicate an existing item, or an earlier row of the same file, are skipped.
    func parseAndInsert(csv: String, into context: ModelContext) -> ImportResult {
        var records = CSVFormat.records(in: csv)
        guard !records.isEmpty else {
            return ImportResult(imported: 0, skipped: 0, errors: [String(localized: "File is empty.")])
        }

        let header = records.removeFirst()
            .map { $0.trimmingCharacters(in: .whitespaces) }
        guard let columns = CSVImportColumns(header: header) else {
            let error = String(localized: "Missing required 'name' column in header.")
            return ImportResult(imported: 0, skipped: 0, errors: [error])
        }

        var relatedEntities = CSVRelatedEntityCache(context: context)

        // Dedup keys of all existing items; new rows are added too, so duplicates within the file are skipped.
        let existingItems = (try? context.fetch(FetchDescriptor<InventoryItem>())) ?? []
        var seen = Set(existingItems.map {
            Self.dedupKey(name: $0.name, serialNumber: $0.serialNumber, roomName: $0.room?.name ?? "")
        })

        var imported = 0
        var skipped = 0
        var errors: [String] = []

        for (offset, fields) in records.enumerated() {
            guard fields.count > columns.name else {
                errors.append(String(localized: "Row \(offset + 2): too few columns, skipped."))  // row 1 is the header
                continue
            }

            let key = Self.dedupKey(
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
        item.purchaseDate = columns.date(at: columns.purchaseDate, in: fields)
        item.lentTo = columns.value(at: columns.lentTo, in: fields)
        item.lentDate = columns.date(at: columns.lentDate, in: fields)
        item.returnDate = columns.date(at: columns.returnDate, in: fields)
        item.disposal = ItemDisposal(rawValue: columns.value(at: columns.disposal, in: fields))
        item.disposalDate = columns.date(at: columns.disposalDate, in: fields)
        item.salePrice = columns.number(at: columns.salePrice, in: fields)
        item.quantity = max(Int(columns.value(at: columns.quantity, in: fields)) ?? 1, 1)
        return item
    }

    /// Produces a stable deduplication key for an inventory item.
    /// Serial number (if present) is treated as a globally unique identifier;
    /// otherwise name + room are combined. All parts ignore case and surrounding whitespace.
    static func dedupKey(name: String, serialNumber: String, roomName: String) -> String {
        let serial = NameMatching.key(for: serialNumber)
        if !serial.isEmpty {
            return "s:\(serial)"
        }
        return "n:\(NameMatching.key(for: name))|r:\(NameMatching.key(for: roomName))"
    }
}
