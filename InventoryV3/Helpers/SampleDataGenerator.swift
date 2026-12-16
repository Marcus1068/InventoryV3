//
//  SampleDataGenerator.swift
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

import SwiftData
import SwiftUI

/// Inserts the demo household of `SampleDataCatalog`: rooms, brands, categories, owners and
/// items, in the language the app is shown in. Skips any entity whose name already exists
/// (case-insensitive) to prevent duplicates.
enum SampleDataGenerator {

    @discardableResult
    static func generate(
        in context: ModelContext,
        language: SampleLanguage = .current,
        now: Date = .now
    ) -> SampleDataResult {
        let rooms = resolve(SampleDataCatalog.rooms, language: language, in: context) { (room: Room, entry) in
            room.sfSymbol = entry.symbol
            room.symbolColor = entry.color?.rawValue
        }
        let brands = resolve(SampleDataCatalog.brands, language: language, in: context) { (brand: Brand, entry) in
            brand.sfSymbol = entry.symbol
            brand.symbolColor = entry.color?.rawValue
        }
        let categories: (byKey: [String: ItemCategory], inserted: Int) = resolve(
            SampleDataCatalog.categories, language: language, in: context
        ) { category, entry in
            category.sfSymbol = entry.symbol
            category.symbolColor = entry.color?.rawValue
        }
        let owners = resolve(SampleDataCatalog.owners, language: language, in: context) { (_: Owner, _) in }

        let existingItemNames = Set(fetchAll(InventoryItem.self, in: context).map { NameMatching.key(for: $0.name) })
        var itemsInserted = 0
        var itemsSkipped = 0

        for spec in SampleDataCatalog.items {
            guard !existingItemNames.contains(NameMatching.key(for: spec.name.text(in: language))) else {
                itemsSkipped += 1
                continue
            }
            guard let room = rooms.byKey[spec.room],
                  let category = categories.byKey[spec.category],
                  let owner = owners.byKey[spec.owner] else {
                assertionFailure("Sample item \(spec.name.english) references an entity missing from the catalog")
                continue
            }
            let item = makeItem(spec, language: language, now: now)
            context.insert(item)
            item.room = room
            item.category = category
            item.owner = owner
            item.brand = spec.brand.flatMap { brands.byKey[$0] }
            if spec.hasTypePlate {
                addTypePlate(to: item, spec: spec, language: language, in: context)
            }
            itemsInserted += 1
        }

        return SampleDataResult(
            itemsInserted: itemsInserted,
            itemsSkipped: itemsSkipped,
            supportingInserted: rooms.inserted + brands.inserted + categories.inserted + owners.inserted
        )
    }

    // MARK: - Private helpers

    private static func fetchAll<Model: PersistentModel>(
        _ type: Model.Type = Model.self,
        in context: ModelContext
    ) -> [Model] {
        (try? context.fetch(FetchDescriptor<Model>())) ?? []
    }

    /// Finds each catalog entry among the existing models by name (case-insensitive), or creates,
    /// sets up and inserts a new model for it. The result is keyed by the entry's `key`.
    private static func resolve<Model: NamedModel & PersistentModel>(
        _ entries: [SampleEntry],
        language: SampleLanguage,
        in context: ModelContext,
        setUp: (Model, SampleEntry) -> Void
    ) -> (byKey: [String: Model], inserted: Int) {
        let existing: [Model] = fetchAll(in: context)
        var byKey: [String: Model] = [:]
        var inserted = 0
        for entry in entries {
            let name = entry.name.text(in: language)
            let key = NameMatching.key(for: name)
            if let match = existing.first(where: { NameMatching.key(for: $0.name) == key }) {
                byKey[entry.key] = match
            } else {
                let model = Model()
                model.name = name
                setUp(model, entry)
                context.insert(model)
                byKey[entry.key] = model
                inserted += 1
            }
        }
        return (byKey, inserted)
    }

    private static func makeItem(_ spec: SampleItemSpec, language: SampleLanguage, now: Date) -> InventoryItem {
        let item = InventoryItem()
        item.name = spec.name.text(in: language)
        item.price = spec.price
        item.quantity = spec.quantity
        item.serialNumber = spec.serial
        item.warrantyMonths = spec.warrantyMonths
        item.remark = spec.remark?.text(in: language) ?? ""
        item.purchaseDate = spec.purchasedDaysAgo.map { daysBefore(now, $0) }
        // Entered into the app some time after the purchase, at most eight months ago.
        item.dateAdded = daysBefore(now, min(spec.purchasedDaysAgo ?? 180, 240))
        if spec.hasPhoto {
            let tile = SampleSymbolTile(symbolName: spec.symbol, color: spec.color.color)
            item.imageData = SampleDocumentRenderer.jpeg(tile)
        }
        if spec.hasReceipt {
            let purchaseDate = item.purchaseDate ?? item.dateAdded
            let receipt = SampleReceipt(spec: spec, purchaseDate: purchaseDate, language: language)
            item.pdfData = SampleDocumentRenderer.pdf(receipt, size: SampleReceipt.size)
        }
        apply(spec.status, to: item, language: language, now: now)
        return item
    }

    private static func apply(
        _ status: SampleItemStatus,
        to item: InventoryItem,
        language: SampleLanguage,
        now: Date
    ) {
        switch status {
        case .inStock:
            break
        case let .lent(person, daysAgo, dueInDays):
            item.lentTo = person.text(in: language)
            item.lentDate = daysBefore(now, daysAgo)
            item.returnDate = daysBefore(now, -dueInDays)
        case let .sold(daysAgo, price):
            item.disposal = .sold
            item.disposalDate = daysBefore(now, daysAgo)
            item.salePrice = price
        case let .disposed(daysAgo):
            item.disposal = .disposed
            item.disposalDate = daysBefore(now, daysAgo)
        case let .givenAway(daysAgo):
            item.disposal = .givenAway
            item.disposalDate = daysBefore(now, daysAgo)
        }
    }

    private static func addTypePlate(
        to item: InventoryItem,
        spec: SampleItemSpec,
        language: SampleLanguage,
        in context: ModelContext
    ) {
        let attachment = ItemAttachment()
        attachment.kind = AttachmentKind.photo.rawValue
        attachment.title = SampleText("Type plate", "Typenschild").text(in: language)
        attachment.data = SampleDocumentRenderer.jpeg(SampleTypePlate(spec: spec, language: language))
        context.insert(attachment)
        attachment.item = item
    }

    private static func daysBefore(_ date: Date, _ days: Int) -> Date {
        Calendar.current.date(byAdding: .day, value: -days, to: date) ?? date
    }
}
