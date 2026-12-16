//
//  SampleItemSpec.swift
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

/// Describes one demo inventory item. Room, category, owner and brand are referenced by key
/// and must match an entry in `SampleDataCatalog`.
nonisolated struct SampleItemSpec: Sendable {
    let name: SampleText
    /// The SF Symbol drawn on the item's sample photo.
    let symbol: String
    let color: SymbolColor
    let room: String
    let category: String
    let owner: String
    /// The price of one piece.
    let price: Double
    var brand: String?
    var quantity = 1
    var serial = ""
    var warrantyMonths = 0
    /// Days since the purchase; nil when the purchase date is unknown.
    var purchasedDaysAgo: Int?
    var remark: SampleText?
    var hasPhoto = true
    /// Whether a sample receipt is attached as the item's PDF document.
    var hasReceipt = false
    /// Whether a picture of the type plate is added as a further photo.
    var hasTypePlate = false
    var status: SampleItemStatus = .inStock
}
