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
}
