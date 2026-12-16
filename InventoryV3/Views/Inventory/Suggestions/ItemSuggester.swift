//
//  ItemSuggester.swift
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
import FoundationModels

/// Asks the on-device Apple Intelligence model which existing room, brand and category fit an
/// item. Nothing leaves the device. Only offered where Apple Intelligence is available.
nonisolated enum ItemSuggester {
    /// The answer for "none of these fit".
    static let noChoice = "none"

    /// Whether the on-device model can be used now: the device supports it, Apple Intelligence
    /// is turned on and the model is downloaded.
    static var isAvailable: Bool {
        SystemLanguageModel.default.isAvailable
    }

    /// The choices offered to the model for one kind of name: each name once, plus "none".
    static func choices(from names: [String]) -> [String] {
        var seen = Set<String>()
        let unique = names
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty && $0.lowercased() != noChoice && seen.insert($0.lowercased()).inserted }
        return unique.isEmpty ? [] : unique + [noChoice]
    }

    /// Picks names for an item from the given lists. Lists that are empty are left out.
    @concurrent
    static func suggest(
        name: String,
        remark: String,
        roomNames: [String],
        brandNames: [String],
        categoryNames: [String]
    ) async throws -> ItemSuggestion {
        let fields: [(key: String, names: [String])] = [
            ("room", roomNames),
            ("brand", brandNames),
            ("category", categoryNames)
        ]
        let offered = fields.filter { !choices(from: $0.names).isEmpty }
        let offeredKeys = Set(offered.map(\.key))
        let properties = offered.map { field in
            DynamicGenerationSchema.Property(
                name: field.key,
                description: fieldDescription(field.key),
                schema: DynamicGenerationSchema(name: field.key.capitalized, anyOf: choices(from: field.names))
            )
        }
        guard !properties.isEmpty else { return ItemSuggestion() }
        let root = DynamicGenerationSchema(name: "ItemClassification", properties: properties)
        let schema = try GenerationSchema(root: root, dependencies: [])

        let session = LanguageModelSession(instructions: instructions)
        let details = remark.isEmpty ? name : "\(name)\nNotes: \(remark)"
        let response = try await session.respond(schema: schema) {
            "Classify this household item for a home inventory:\n\(details)"
        }
        func pick(_ key: String) -> String? {
            guard offeredKeys.contains(key),
                  let value = try? response.content.value(String.self, forProperty: key),
                  value != noChoice else { return nil }
            return value
        }
        return ItemSuggestion(roomName: pick("room"), brandName: pick("brand"), categoryName: pick("category"))
    }

    /// What a field means, for the model.
    private static func fieldDescription(_ key: String) -> String {
        switch key {
        case "room": "The room of the home where this item is usually kept"
        case "brand": "The maker or brand of this item"
        default: "The kind of item"
        }
    }

    private static var instructions: String {
        var text = """
            You sort the belongings of a household into rooms, brands and categories. \
            For each field, pick the option that fits the item best. \
            Pick "none" when no option clearly fits or the item does not say, for example \
            when the brand is not named and cannot be told from the item.
            """
        let locale = Locale.current
        if !Locale.Language(identifier: "en_US").isEquivalent(to: locale.language) {
            text = "The person's locale is \(locale.identifier). " + text
        }
        return text
    }
}
