//
//  CSVImportColumns.swift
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

/// Column positions of a CSV import file, resolved from its header row.
/// Only `name` is required; every other column is optional.
struct CSVImportColumns {
    let name: Int
    let price: Int?
    let remark: Int?
    let serialNumber: Int?
    let warrantyMonths: Int?
    let dateAdded: Int?
    let roomName: Int?
    let brandName: Int?
    let categoryName: Int?
    let ownerName: Int?
    /// Added in 1.3 at the end, so files from older versions still import.
    let purchaseDate: Int?
    /// Lending and disposal, added in 1.4 at the end.
    let lentTo: Int?
    let lentDate: Int?
    let returnDate: Int?
    let disposal: Int?
    let disposalDate: Int?
    let salePrice: Int?
    /// Added in 1.6; a missing or empty field means one piece.
    let quantity: Int?

    /// Returns `nil` when the header has no `name` column.
    init?(header: [String]) {
        guard let name = header.firstIndex(of: "name") else { return nil }
        self.name = name
        price = header.firstIndex(of: "price")
        remark = header.firstIndex(of: "remark")
        serialNumber = header.firstIndex(of: "serialNumber")
        warrantyMonths = header.firstIndex(of: "warrantyMonths")
        dateAdded = header.firstIndex(of: "dateAdded")
        roomName = header.firstIndex(of: "roomName")
        brandName = header.firstIndex(of: "brandName")
        categoryName = header.firstIndex(of: "categoryName")
        ownerName = header.firstIndex(of: "ownerName")
        purchaseDate = header.firstIndex(of: "purchaseDate")
        lentTo = header.firstIndex(of: "lentTo")
        lentDate = header.firstIndex(of: "lentDate")
        returnDate = header.firstIndex(of: "returnDate")
        disposal = header.firstIndex(of: "disposal")
        disposalDate = header.firstIndex(of: "disposalDate")
        salePrice = header.firstIndex(of: "salePrice")
        quantity = header.firstIndex(of: "quantity")
    }

    /// The ISO 8601 date at `column`; `nil` when the field is empty or not a date.
    func date(at column: Int?, in fields: [String]) -> Date? {
        let field = value(at: column, in: fields)
        return field.isEmpty ? nil : try? Date(field, strategy: .iso8601)
    }

    /// The number at `column`; `nil` when the field is empty or not a number.
    func number(at column: Int?, in fields: [String]) -> Double? {
        Double(value(at: column, in: fields))
    }

    /// The field at `column`, or an empty string if the column is absent or the row is too short.
    func value(at column: Int?, in fields: [String]) -> String {
        guard let column, column < fields.count else { return "" }
        return fields[column]
    }
}
