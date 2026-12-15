//
//  InventoryBackup+Restore.swift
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
import SwiftData

@MainActor
extension InventoryBackup {
    /// Replaces everything in `context` with this backup and saves. Models are deleted one by
    /// one rather than in a batch, so iCloud passes the deletion on to the other devices.
    func restore(into context: ModelContext) throws {
        try Self.deleteAll(ItemAttachment.self, in: context)
        try Self.deleteAll(InventoryItem.self, in: context)
        try Self.deleteAll(Room.self, in: context)
        try Self.deleteAll(Brand.self, in: context)
        try Self.deleteAll(ItemCategory.self, in: context)
        try Self.deleteAll(Owner.self, in: context)

        let rooms = rooms.map { saved in
            let room = Room()
            room.name = saved.name
            room.sfSymbol = saved.symbol ?? room.sfSymbol
            room.symbolColor = saved.symbolColor
            room.photoData = saved.imageData
            context.insert(room)
            return room
        }
        let brands = brands.map { saved in
            let brand = Brand()
            brand.name = saved.name
            brand.sfSymbol = saved.symbol ?? brand.sfSymbol
            brand.symbolColor = saved.symbolColor
            context.insert(brand)
            return brand
        }
        let categories = categories.map { saved in
            let category = ItemCategory()
            category.name = saved.name
            category.sfSymbol = saved.symbol ?? category.sfSymbol
            category.symbolColor = saved.symbolColor
            context.insert(category)
            return category
        }
        let owners = owners.map { saved in
            let owner = Owner()
            owner.name = saved.name
            owner.imageData = saved.imageData
            context.insert(owner)
            return owner
        }

        for saved in items {
            let item = InventoryItem()
            context.insert(item)
            saved.apply(to: item)
            item.room = saved.room.flatMap { rooms[safe: $0] }
            item.brand = saved.brand.flatMap { brands[safe: $0] }
            item.category = saved.category.flatMap { categories[safe: $0] }
            item.owner = saved.owner.flatMap { owners[safe: $0] }
            item.attachments = saved.attachments.map { $0.makeAttachment(in: context) }
        }
        try context.save()
    }

    private static func deleteAll<Model: PersistentModel>(_ type: Model.Type, in context: ModelContext) throws {
        for model in try context.fetch(FetchDescriptor<Model>()) {
            context.delete(model)
        }
    }
}

@MainActor
extension BackupItem {
    /// Copies the item's own fields; relationships and attachments are set by the caller.
    func apply(to item: InventoryItem) {
        item.id = id
        item.name = name
        item.price = price
        item.quantity = max(quantity, 1)
        item.remark = remark
        item.serialNumber = serialNumber
        item.warrantyMonths = warrantyMonths
        item.dateAdded = dateAdded
        item.purchaseDate = purchaseDate
        item.lentTo = lentTo
        item.lentDate = lentDate
        item.returnDate = returnDate
        item.disposalKind = disposalKind
        item.disposalDate = disposalDate
        item.salePrice = salePrice
        item.imageData = imageData
        item.pdfData = pdfData
    }
}

@MainActor
extension BackupAttachment {
    func makeAttachment(in context: ModelContext) -> ItemAttachment {
        let attachment = ItemAttachment()
        attachment.id = id
        attachment.kind = kind
        attachment.title = title
        attachment.data = data
        attachment.dateAdded = dateAdded
        attachment.sortIndex = sortIndex
        context.insert(attachment)
        return attachment
    }
}
