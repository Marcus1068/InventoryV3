//
//  InventoryBackup+Snapshot.swift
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
    /// A backup of everything in `context`.
    init(context: ModelContext, appVersion: String? = nil, created: Date = .now) throws {
        let rooms = try context.fetch(FetchDescriptor<Room>(sortBy: [SortDescriptor(\.name)]))
        let brands = try context.fetch(FetchDescriptor<Brand>(sortBy: [SortDescriptor(\.name)]))
        let categories = try context.fetch(FetchDescriptor<ItemCategory>(sortBy: [SortDescriptor(\.name)]))
        let owners = try context.fetch(FetchDescriptor<Owner>(sortBy: [SortDescriptor(\.name)]))
        let items = try context.fetch(FetchDescriptor<InventoryItem>(sortBy: [SortDescriptor(\.name)]))

        let roomIndex = Self.positions(of: rooms)
        let brandIndex = Self.positions(of: brands)
        let categoryIndex = Self.positions(of: categories)
        let ownerIndex = Self.positions(of: owners)

        self.init(
            format: Self.currentFormat,
            created: created,
            appVersion: appVersion ?? Bundle.main.appVersion,
            rooms: rooms.map {
                BackupCollection(
                    name: $0.name, symbol: $0.sfSymbol, symbolColor: $0.symbolColor, imageData: $0.photoData
                )
            },
            brands: brands.map { BackupCollection(name: $0.name, symbol: $0.sfSymbol, symbolColor: $0.symbolColor) },
            categories: categories.map {
                BackupCollection(name: $0.name, symbol: $0.sfSymbol, symbolColor: $0.symbolColor)
            },
            owners: owners.map { BackupCollection(name: $0.name, imageData: $0.imageData) },
            items: items.map { item in
                BackupItem(
                    item: item,
                    room: item.room.flatMap { roomIndex[$0.persistentModelID] },
                    brand: item.brand.flatMap { brandIndex[$0.persistentModelID] },
                    category: item.category.flatMap { categoryIndex[$0.persistentModelID] },
                    owner: item.owner.flatMap { ownerIndex[$0.persistentModelID] }
                )
            }
        )
    }

    private static func positions<Model: PersistentModel>(of models: [Model]) -> [PersistentIdentifier: Int] {
        Dictionary(uniqueKeysWithValues: models.enumerated().map { ($1.persistentModelID, $0) })
    }
}

@MainActor
extension BackupItem {
    /// The item's fields, with its rooms, brand, category and owner as positions in the backup.
    init(item: InventoryItem, room: Int?, brand: Int?, category: Int?, owner: Int?) {
        self.init(
            id: item.id,
            name: item.name,
            price: item.price,
            quantity: item.pieces,
            remark: item.remark,
            serialNumber: item.serialNumber,
            warrantyMonths: item.warrantyMonths,
            dateAdded: item.dateAdded,
            purchaseDate: item.purchaseDate,
            lentTo: item.lentTo,
            lentDate: item.lentDate,
            returnDate: item.returnDate,
            disposalKind: item.disposalKind,
            disposalDate: item.disposalDate,
            salePrice: item.salePrice,
            imageData: item.imageData,
            pdfData: item.pdfData,
            room: room,
            brand: brand,
            category: category,
            owner: owner,
            attachments: item.sortedAttachments.map { attachment in
                BackupAttachment(
                    id: attachment.id,
                    kind: attachment.kind,
                    title: attachment.title,
                    data: attachment.data ?? Data(),
                    dateAdded: attachment.dateAdded,
                    sortIndex: attachment.sortIndex
                )
            }
        )
    }
}
