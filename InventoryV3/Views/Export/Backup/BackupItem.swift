//
//  BackupItem.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 16.12.26.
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

/// An item in a backup, with every field, its photo, receipt and attachments. Rooms, brands,
/// categories and owners are positions in the backup's lists.
nonisolated struct BackupItem: Codable, Sendable, Equatable {
    var id: UUID
    var name: String
    var price: Double
    var quantity: Int
    var remark: String
    var serialNumber: String
    var warrantyMonths: Int
    var dateAdded: Date
    var purchaseDate: Date?
    var lentTo: String
    var lentDate: Date?
    var returnDate: Date?
    var disposalKind: String?
    var disposalDate: Date?
    var salePrice: Double?
    var imageData: Data?
    var pdfData: Data?
    var room: Int?
    var brand: Int?
    var category: Int?
    var owner: Int?
    var attachments: [BackupAttachment]
}
