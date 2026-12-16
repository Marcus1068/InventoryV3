//
//  IntentListTextTests.swift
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
import Testing
@testable import InventoryV3

@Suite("Spoken item lists")
struct IntentListTextTests {
    @Test("Short lists are read out in full")
    func shortList() {
        let text = IntentListText.list(["Drill", "Lamp"])
        #expect(text.contains("Drill"))
        #expect(text.contains("Lamp"))
    }

    @Test("Long lists name the first few and count the rest")
    func longList() {
        let names = (1...8).map { "Item \($0)" }
        let text = IntentListText.list(names)
        #expect(text.contains("Item 5"))
        #expect(!text.contains("Item 6"))
        #expect(text.contains("3"))
    }
}
