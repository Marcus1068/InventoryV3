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

/// Inserts a set of demo rooms, brands, categories, owners, and inventory items.
/// Skips any entity whose name already exists (case-insensitive) to prevent duplicates.
enum SampleDataGenerator {

    @discardableResult
    static func generate(in context: ModelContext) -> SampleDataResult {
        let rooms = resolve(SampleDataCatalog.rooms, existing: fetchAll(in: context), in: context) {
            makeRoom($0)
        }
        let brands = resolve(SampleDataCatalog.brands, existing: fetchAll(in: context), in: context) {
            makeBrand($0)
        }
        let categories = resolve(SampleDataCatalog.categories, existing: fetchAll(in: context), in: context) {
            makeCategory($0)
        }
        let owners = resolve(SampleDataCatalog.owners.map { ($0, "") }, existing: fetchAll(in: context), in: context) {
            makeOwner($0)
        }

        let existingItemNames = Set(fetchAll(InventoryItem.self, in: context).map { NameMatching.key(for: $0.name) })
        var itemsInserted = 0
        var itemsSkipped = 0

        for spec in SampleDataCatalog.items {
            guard !existingItemNames.contains(NameMatching.key(for: spec.name)) else {
                itemsSkipped += 1
                continue
            }
            guard let room = rooms.byName[spec.room],
                  let brand = brands.byName[spec.brand],
                  let category = categories.byName[spec.category],
                  let owner = owners.byName[spec.owner] else {
                assertionFailure("Sample item \(spec.name) references an entity missing from SampleDataCatalog")
                continue
            }
            let item = makeItem(spec)
            item.room = room
            item.brand = brand
            item.category = category
            item.owner = owner
            context.insert(item)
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

    /// Finds each catalog entry among the existing models by name (case-insensitive),
    /// or creates and inserts a new model for it.
    private static func resolve<Model: NamedModel>(
        _ entries: [SampleDataCatalog.Entry],
        existing: [Model],
        in context: ModelContext,
        make: (SampleDataCatalog.Entry) -> Model
    ) -> (byName: [String: Model], inserted: Int) {
        var byName: [String: Model] = [:]
        var inserted = 0
        for entry in entries {
            let key = NameMatching.key(for: entry.name)
            if let match = existing.first(where: { NameMatching.key(for: $0.name) == key }) {
                byName[entry.name] = match
            } else {
                let model = make(entry)
                context.insert(model)
                byName[entry.name] = model
                inserted += 1
            }
        }
        return (byName, inserted)
    }

    private static func makeRoom(_ entry: SampleDataCatalog.Entry) -> Room {
        let room = Room()
        room.name = entry.name
        room.sfSymbol = entry.symbol
        return room
    }

    private static func makeBrand(_ entry: SampleDataCatalog.Entry) -> Brand {
        let brand = Brand()
        brand.name = entry.name
        brand.sfSymbol = entry.symbol
        return brand
    }

    private static func makeCategory(_ entry: SampleDataCatalog.Entry) -> ItemCategory {
        let category = ItemCategory()
        category.name = entry.name
        category.sfSymbol = entry.symbol
        return category
    }

    private static func makeOwner(_ entry: SampleDataCatalog.Entry) -> Owner {
        let owner = Owner()
        owner.name = entry.name
        return owner
    }

    private static func makeItem(_ spec: SampleItemSpec) -> InventoryItem {
        let item = InventoryItem()
        item.name = spec.name
        item.price = spec.price
        item.serialNumber = spec.serial
        item.warrantyMonths = spec.warrantyMonths
        item.remark = spec.remark
        item.dateAdded = Calendar.current.date(byAdding: .day, value: -spec.daysAgo, to: .now) ?? .now
        item.purchaseDate = item.dateAdded
        item.imageData = renderedSymbolImage(named: spec.symbol, color: spec.color)
        return item
    }

    /// Renders an SF Symbol tile (see `SampleSymbolTile`) at 2× scale and returns it as JPEG data.
    private static func renderedSymbolImage(named symbolName: String, color: Color) -> Data? {
        let renderer = ImageRenderer(content: SampleSymbolTile(symbolName: symbolName, color: color))
        renderer.scale = 2
        renderer.isOpaque = true
        return renderer.uiImage?.jpegData(compressionQuality: 0.8)
    }
}
