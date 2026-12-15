//
//  SymbolCatalogTests.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 15.12.26.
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
import UIKit
@testable import InventoryV3

@Suite("Symbol catalog")
struct SymbolCatalogTests {
    @Test("Every symbol in the catalog exists")
    func symbolsExist() {
        let missing = SymbolCatalog.allNames.filter { UIImage(systemName: $0) == nil }.sorted()
        #expect(missing.isEmpty, "Missing symbols: \(missing)")
    }

    @Test("Every group has symbols and no symbol twice")
    func groups() {
        for group in SymbolGroup.allCases {
            let names = group.entries.map(\.name)
            #expect(!names.isEmpty, "\(group) is empty")
            #expect(Set(names).count == names.count, "\(group) has a symbol twice")
        }
    }

    @Test("Every context shows every group once")
    func contexts() {
        for context in [SymbolPickerContext.room, .brand, .category] {
            #expect(context.groupOrder.count == SymbolGroup.allCases.count)
            #expect(Set(context.groupOrder) == Set(SymbolGroup.allCases))
        }
    }

    @Test("Rooms start with rooms, categories with electronics, brands with general")
    func groupOrder() {
        #expect(SymbolCatalog.groups(for: .room, matching: "").first?.group == .rooms)
        #expect(SymbolCatalog.groups(for: .category, matching: "").first?.group == .electronics)
        #expect(SymbolCatalog.groups(for: .brand, matching: "").first?.group == .general)
    }

    @Test("Search finds symbols by German keyword, English name and group")
    func search() {
        let fridge = SymbolCatalog.groups(for: .category, matching: "kühlschrank").flatMap(\.entries).map(\.name)
        #expect(fridge.contains("refrigerator"))
        let saucer = SymbolCatalog.groups(for: .category, matching: "saucer").flatMap(\.entries).map(\.name)
        #expect(saucer.contains("cup.and.saucer"))
        let garden = SymbolCatalog.groups(for: .room, matching: "Werkzeug")
        #expect(garden.contains { $0.group == .tools && $0.entries == SymbolGroup.tools.entries })
        #expect(SymbolCatalog.groups(for: .room, matching: "xyzzy").isEmpty)
    }

    @Test("Symbols used by the sample data are offered")
    func sampleSymbols() {
        let sample = SampleDataCatalog.rooms.map(\.symbol)
            + SampleDataCatalog.brands.map(\.symbol)
            + SampleDataCatalog.categories.map(\.symbol)
        let missing = Set(sample).subtracting(SymbolCatalog.allNames).sorted()
        #expect(missing.isEmpty, "Not in the catalog: \(missing)")
    }

    @Test("Symbols newer than iOS 26.2 name the release that added them")
    func releases() throws {
        // The system's own list of when each symbol arrived, by year: 2026 is iOS 27.0.
        let url = URL(filePath: "/System/Library/CoreServices/CoreGlyphs.bundle/Contents/Resources/")
            .appending(path: "name_availability.plist")
        let data = try Data(contentsOf: url)
        let plist = try #require(try PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any])
        let years = try #require(plist["symbols"] as? [String: String])
        let releases: [String: SymbolRelease] = ["2026": .v27, "2026.2": .v27x2, "2026.3": .v27x3]
        for entry in SymbolGroup.allCases.flatMap(\.entries) {
            let year = try #require(years[entry.name], "\(entry.name) is not a system symbol")
            let isNew = year.compare("2025.1", options: .numeric) == .orderedDescending
            if isNew {
                #expect(entry.since == releases[year], "\(entry.name) came with \(year)")
            } else {
                #expect(entry.since == nil, "\(entry.name) is old enough for iOS 26.2")
            }
        }
    }

    @Test("Symbols this system lacks are left out of the picker")
    func unavailableHidden() {
        let all = SymbolCatalog.groups(for: .category, matching: "", isAvailable: { _ in true })
        let old = SymbolCatalog.groups(for: .category, matching: "", isAvailable: { $0.since == nil })
        let sports = { (groups: [(group: SymbolGroup, entries: [SymbolEntry])]) in
            groups.first { $0.group == .sports }?.entries.map(\.name) ?? []
        }
        #expect(sports(all).contains("kettlebell"))
        #expect(!sports(old).contains("kettlebell"))
        #expect(sports(old).contains("dumbbell"))
    }

    @Test("The most used symbols come first, at most the limit")
    func mostUsed() {
        let used = SymbolCatalog.mostUsed(["tv", "house", "tv", "", "sofa", "house", "tv"], limit: 2)
        #expect(used == ["tv", "house"])
        #expect(SymbolCatalog.mostUsed(["a", "b"]) == ["a", "b"])
    }
}
