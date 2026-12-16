//
//  InventoryItem.swift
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

@Model
final class InventoryItem {
    var id: UUID = UUID()
    var name: String = ""
    /// The price of one piece.
    var price: Double = 0.0
    /// How many pieces the item stands for, e.g. 6 chairs; added in 1.6. Read `pieces`.
    var quantity: Int = 1
    var remark: String = ""
    var serialNumber: String = ""
    var warrantyMonths: Int = 0
    var dateAdded: Date = Date.now
    /// The day the item was bought; `nil` when unknown. Added in 1.3, so older items have none.
    var purchaseDate: Date?
    /// Who the item is lent to; empty while it is at home. Added in 1.4.
    var lentTo: String = ""
    /// The day the item was lent out.
    var lentDate: Date?
    /// The day the item should come back; `nil` when no date was agreed.
    var returnDate: Date?
    /// Why the item left the inventory (an `ItemDisposal` raw value); `nil` while it is owned.
    var disposalKind: String?
    /// The day the item was sold, disposed of or given away.
    var disposalDate: Date?
    /// What the item was sold for; `nil` when unknown or not sold.
    var salePrice: Double?
    // Not `.externalStorage`: migrating existing stores to it turned every missing photo and
    // document into empty data. CloudKit stores large values as assets anyway.
    var imageData: Data?
    var pdfData: Data?

    @Relationship(deleteRule: .nullify, inverse: \Room.items) var room: Room?
    @Relationship(deleteRule: .nullify, inverse: \Brand.items) var brand: Brand?
    @Relationship(deleteRule: .nullify, inverse: \ItemCategory.items) var category: ItemCategory?
    @Relationship(deleteRule: .nullify, inverse: \Owner.items) var owner: Owner?
    /// Further photos and documents; added in 1.6. Read `sortedAttachments`.
    @Relationship(deleteRule: .cascade, inverse: \ItemAttachment.item) var attachments: [ItemAttachment]?

    init() {}
}

/// Stated outright: when App Intents are in the module, the compiler does not always find
/// the conformance that `@Model` implies, e.g. for `TableColumnCustomization<InventoryItem>`.
extension InventoryItem: Identifiable {}
