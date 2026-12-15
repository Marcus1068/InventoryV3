//
//  InventoryBackupTests.swift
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
import Testing
@testable import InventoryV3

@Suite("Inventory backup")
struct InventoryBackupTests {

    /// A store with one fully filled item, a second item and an unused brand.
    private func filledStore() throws -> (store: TestModelStore, itemID: UUID) {
        let store = try TestModelStore()
        let room = store.room("Kitchen")
        room.sfSymbol = "fork.knife"
        room.symbolColor = "orange"
        room.photoData = Data([1, 2, 3])
        let owner = store.owner("Anna")
        owner.imageData = Data([4, 5])
        let brand = Brand()
        brand.name = "Bosch"
        store.context.insert(brand)
        let unused = Brand()
        unused.name = "Unused"
        store.context.insert(unused)
        let category = ItemCategory()
        category.name = "Appliances"
        category.symbolColor = "teal"
        store.context.insert(category)

        let item = store.item("Dishwasher", price: 649.5, room: room, owner: owner)
        item.brand = brand
        item.category = category
        item.quantity = 2
        item.remark = "Silence plus"
        item.serialNumber = "SN-1"
        item.warrantyMonths = 24
        item.purchaseDate = try Date("2025-03-01T00:00:00Z", strategy: .iso8601)
        item.lentTo = "Tom"
        item.lentDate = try Date("2026-11-01T00:00:00Z", strategy: .iso8601)
        item.imageData = Data([9, 9, 9])
        item.pdfData = Data("%PDF".utf8)
        item.applyAttachments(
            [
                AttachmentDraft(kind: .photo, title: "Type plate", data: Data([7])),
                AttachmentDraft(kind: .document, title: "Manual", data: Data([8, 8]))
            ],
            in: store.context
        )
        store.item("Kettle", price: 30)
        try store.context.save()
        return (store, item.id)
    }

    @Test("A backup survives writing, reading and restoring into another store")
    func roundTrip() throws {
        let (source, itemID) = try filledStore()
        let backup = try InventoryBackup(context: source.context, appVersion: "1.6")
        let decoded = try InventoryBackup.decode(try backup.encoded())
        #expect(decoded == backup)
        #expect(decoded.brands.map(\.name) == ["Bosch", "Unused"])

        let target = try TestModelStore()
        target.item("Old item")
        try target.context.save()
        try decoded.restore(into: target.context)

        let items = try target.items()
        #expect(items.map(\.name) == ["Dishwasher", "Kettle"])
        let item = try #require(items.first)
        #expect(item.id == itemID)
        #expect(item.price == 649.5)
        #expect(item.quantity == 2)
        #expect(item.remark == "Silence plus")
        #expect(item.serialNumber == "SN-1")
        #expect(item.warrantyMonths == 24)
        #expect(item.purchaseDate == (try Date("2025-03-01T00:00:00Z", strategy: .iso8601)))
        #expect(item.lentTo == "Tom")
        #expect(item.imageData == Data([9, 9, 9]))
        #expect(item.pdfData == Data("%PDF".utf8))
        #expect(item.room?.name == "Kitchen")
        #expect(item.room?.sfSymbol == "fork.knife")
        #expect(item.room?.symbolColor == "orange")
        #expect(item.room?.photoData == Data([1, 2, 3]))
        #expect(item.brand?.name == "Bosch")
        #expect(item.category?.symbolColor == "teal")
        #expect(item.owner?.imageData == Data([4, 5]))
        #expect(item.sortedAttachments.map(\.title) == ["Type plate", "Manual"])
        #expect(item.sortedAttachments.map(\.attachmentKind) == [.photo, .document])
        #expect(try target.context.fetchCount(FetchDescriptor<Brand>()) == 2)
        #expect(try target.context.fetchCount(FetchDescriptor<Room>()) == 1)
    }

    @Test("Restoring replaces everything that was there")
    func replaces() throws {
        let target = try TestModelStore()
        let room = target.room("Garage")
        let old = target.item("Old item", room: room)
        old.applyAttachments([AttachmentDraft(kind: .photo, data: Data([1]))], in: target.context)
        try target.context.save()

        let empty = InventoryBackup(
            format: InventoryBackup.currentFormat, created: .now, appVersion: "1.6",
            rooms: [], brands: [], categories: [], owners: [], items: []
        )
        try empty.restore(into: target.context)
        #expect(try target.items().isEmpty)
        #expect(try target.context.fetchCount(FetchDescriptor<Room>()) == 0)
        #expect(try target.context.fetchCount(FetchDescriptor<ItemAttachment>()) == 0)
    }

    @Test("Files that are not backups, or come from a newer app, are refused")
    func refusals() throws {
        #expect(throws: BackupError.unreadable) { try InventoryBackup.decode(Data("name,price".utf8)) }
        var newer = InventoryBackup(
            format: InventoryBackup.currentFormat + 1, created: .now, appVersion: "9",
            rooms: [], brands: [], categories: [], owners: [], items: []
        )
        let data = try newer.encoded()
        #expect(throws: BackupError.newerFormat) { try InventoryBackup.decode(data) }
        newer.format = InventoryBackup.currentFormat
        #expect(try InventoryBackup.decode(try newer.encoded()) == newer)
    }

    @Test("Positions out of range leave the relationship empty")
    func badPositions() throws {
        let item = BackupItem(
            id: UUID(), name: "Lamp", price: 0, quantity: 0, remark: "", serialNumber: "", warrantyMonths: 0,
            dateAdded: .now, lentTo: "", room: 5, brand: nil, category: nil, owner: -1, attachments: []
        )
        let backup = InventoryBackup(
            format: 1, created: .now, appVersion: "1.6",
            rooms: [], brands: [], categories: [], owners: [], items: [item]
        )
        let target = try TestModelStore()
        try backup.restore(into: target.context)
        let restored = try #require(try target.items().first)
        #expect(restored.room == nil)
        #expect(restored.owner == nil)
        #expect(restored.quantity == 1)
    }

    @Test("The suggested file name carries the date")
    func fileName() throws {
        let date = try Date("2026-12-16T12:00:00Z", strategy: .iso8601)
        #expect(BackupViewModel.fileName(for: date).contains("2026-12-16"))
    }
}
