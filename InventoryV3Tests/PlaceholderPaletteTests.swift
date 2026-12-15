//
//  PlaceholderPaletteTests.swift
//  InventoryV3Tests
//
//  Created by Marcus Deuß on 14.12.26.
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

import Testing
import SwiftUI
@testable import InventoryV3

@Suite("Placeholder palette")
struct PlaceholderPaletteTests {

    @Test("An empty key has no palette colour")
    func emptyKey() {
        #expect(PlaceholderPalette.index(for: "") == nil)
        #expect(PlaceholderPalette.index(for: "   ") == nil)
    }

    @Test("Indices are stable, in range and ignore case and whitespace")
    func stableIndices() throws {
        let index = try #require(PlaceholderPalette.index(for: "Electronics"))
        #expect(PlaceholderPalette.colors.indices.contains(index))
        #expect(PlaceholderPalette.index(for: " electronics ") == index)
        // djb2 is fixed, so the colour never changes between launches or devices
        #expect(PlaceholderPalette.index(for: "Electronics") == index)
    }

    @Test("The sample categories are spread over different colours")
    func sampleCategoriesDiffer() {
        let indices = SampleDataCatalog.categories.compactMap { PlaceholderPalette.index(for: $0.name) }
        #expect(indices.count == SampleDataCatalog.categories.count)
        #expect(Set(indices).count >= SampleDataCatalog.categories.count - 1)
    }

    @Test("A chosen colour wins over the one from the name; unknown or missing names fall back")
    func chosenColor() {
        #expect(PlaceholderPalette.color(for: "Electronics", chosen: "teal") == .teal)
        let automatic = PlaceholderPalette.color(for: "Electronics")
        #expect(PlaceholderPalette.color(for: "Electronics", chosen: nil) == automatic)
        #expect(PlaceholderPalette.color(for: "Electronics", chosen: "plaid") == automatic)
        #expect(PlaceholderPalette.color(for: "", chosen: "red") == .red)
    }

    @Test("Stored colour names stay the same, because they are saved and synced")
    func storedNames() {
        #expect(SymbolColor.allCases.map(\.rawValue) == [
            "red", "orange", "yellow", "green", "mint", "teal", "cyan",
            "blue", "indigo", "purple", "pink", "brown", "gray"
        ])
        for color in SymbolColor.allCases {
            #expect(SymbolColor.color(named: color.rawValue) == color.color)
        }
    }
}
