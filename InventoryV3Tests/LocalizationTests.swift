//
//  LocalizationTests.swift
//  InventoryV3Tests
//
//  Created by Marcus Deuß on 15.12.26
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
import Testing
@testable import InventoryV3

/// The German localization is compiled into the app and covers the main navigation.
@Suite("German localization")
struct LocalizationTests {
    let german: Bundle

    init() throws {
        let path = try #require(Bundle.main.path(forResource: "de", ofType: "lproj"))
        german = try #require(Bundle(path: path))
    }

    @Test("Tab titles and common actions are translated", arguments: [
        ("Inventory", "Inventar"),
        ("Manage", "Verwalten"),
        ("Reports", "Berichte"),
        ("Settings", "Einstellungen"),
        ("Delete", "Löschen"),
        ("Cancel", "Abbrechen")
    ])
    func translated(english: String, expectedGerman: String) {
        #expect(german.localizedString(forKey: english, value: nil, table: nil) == expectedGerman)
    }

    @Test("Theme names are translated")
    func themeNames() {
        #expect(german.localizedString(forKey: "Ocean", value: nil, table: nil) == "Ozean")
        #expect(german.localizedString(forKey: "Sunset", value: nil, table: nil) == "Sonnenuntergang")
    }
}
