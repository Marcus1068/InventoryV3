//
//  PrintShortcutTests.swift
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

import Testing
@testable import InventoryV3

@Suite("Print shortcut")
struct PrintShortcutTests {
    @Test("The report on screen gets ⌘P, even with an item selected")
    func report() {
        #expect(PrintShortcut.target(hasReport: true, hasSelectedItem: false) == .report)
        #expect(PrintShortcut.target(hasReport: true, hasSelectedItem: true) == .report)
    }

    @Test("Without a report, the selected item's data sheet gets ⌘P")
    func dataSheet() {
        #expect(PrintShortcut.target(hasReport: false, hasSelectedItem: true) == .dataSheet)
    }

    @Test("Otherwise ⌘P opens the inventory report")
    func inventoryReport() {
        #expect(PrintShortcut.target(hasReport: false, hasSelectedItem: false) == .inventoryReport)
    }
}
