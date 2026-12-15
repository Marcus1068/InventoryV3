//
//  MissingDetail.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 15.12.26.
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

/// A detail an item should have to be documented well, for example for an insurance claim.
enum MissingDetail: String, CaseIterable, Identifiable {
    case photo
    case price
    case serialNumber
    case purchaseDate
    case document

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .photo: "Photo"
        case .price: "Price"
        case .serialNumber: "Serial Number"
        case .purchaseDate: "Purchase Date"
        case .document: "Receipt"
        }
    }

    var symbolName: String {
        switch self {
        case .photo: "photo"
        case .price: "banknote"
        case .serialNumber: "number"
        case .purchaseDate: "calendar"
        case .document: "doc.text"
        }
    }

    /// Whether `item` lacks this detail.
    func isMissing(in item: InventoryItem) -> Bool {
        switch self {
        case .photo: item.imageData == nil
        case .price: item.price <= 0
        case .serialNumber: item.serialNumber.trimmingCharacters(in: .whitespaces).isEmpty
        case .purchaseDate: item.purchaseDate == nil
        case .document: item.pdfData == nil
        }
    }
}
