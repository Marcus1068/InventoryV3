//
//  CSVRelatedEntityCache.swift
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

/// Looks up rooms, brands, categories and owners by name during a CSV import,
/// creating and inserting any that don't exist yet so each name maps to a single entity.
///
/// Names are matched ignoring case and surrounding whitespace, like the duplicate check in the
/// Manage screens. A newly created entity keeps the (trimmed) spelling of its first occurrence.
struct CSVRelatedEntityCache {
    private var rooms: [String: Room]
    private var brands: [String: Brand]
    private var categories: [String: ItemCategory]
    private var owners: [String: Owner]

    init(context: ModelContext) {
        rooms = Self.existing(in: context)
        brands = Self.existing(in: context)
        categories = Self.existing(in: context)
        owners = Self.existing(in: context)
    }

    /// Each lookup returns `nil` for an empty or whitespace-only name.
    mutating func room(named name: String, in context: ModelContext) -> Room? {
        Self.resolve(name, in: &rooms, context: context) { Room() }
    }

    mutating func brand(named name: String, in context: ModelContext) -> Brand? {
        Self.resolve(name, in: &brands, context: context) { Brand() }
    }

    mutating func category(named name: String, in context: ModelContext) -> ItemCategory? {
        Self.resolve(name, in: &categories, context: context) { ItemCategory() }
    }

    mutating func owner(named name: String, in context: ModelContext) -> Owner? {
        Self.resolve(name, in: &owners, context: context) { Owner() }
    }

    // MARK: - Private

    private static func existing<Model: NamedModel>(in context: ModelContext) -> [String: Model] {
        let models = (try? context.fetch(FetchDescriptor<Model>())) ?? []
        return Dictionary(models.map { (key(for: $0.name), $0) }, uniquingKeysWith: { first, _ in first })
    }

    /// The comparison key for a name: trimmed and lowercased.
    static func key(for name: String) -> String {
        name.trimmingCharacters(in: .whitespaces).lowercased()
    }

    private static func resolve<Model: NamedModel>(
        _ name: String,
        in map: inout [String: Model],
        context: ModelContext,
        make: () -> Model
    ) -> Model? {
        let key = key(for: name)
        guard !key.isEmpty else { return nil }
        if let existing = map[key] { return existing }
        let model = make()
        model.name = name.trimmingCharacters(in: .whitespaces)
        context.insert(model)
        map[key] = model
        return model
    }
}
