//
//  InventoryTableColumnTests.swift
//  InventoryV3Tests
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

import Foundation
import SwiftUI
import Testing
@testable import InventoryV3

@Suite("Inventory table columns")
struct InventoryTableColumnTests {
    @Test("Columns are shown until hidden, and can be shown again")
    func visibility() {
        var customization = TableColumnCustomization<InventoryItem>()
        #expect(InventoryTableColumn.allCases.allSatisfy { customization.isShown($0) })
        customization.setShown(.added, false)
        #expect(!customization.isShown(.added))
        #expect(customization.isShown(.price))
        customization.setShown(.added, true)
        #expect(customization.isShown(.added))
    }

    @Test("Hidden columns survive saving and restoring")
    func storage() throws {
        var customization = TableColumnCustomization<InventoryItem>()
        customization.setShown(.owner, false)
        let restored = try #require(TableColumnCustomization<InventoryItem>(storageData: customization.storageData))
        #expect(!restored.isShown(.owner))
        #expect(restored.isShown(.room))
    }

    @Test("Nothing saved, or unreadable data, restores nothing")
    func missingStorage() {
        #expect(TableColumnCustomization<InventoryItem>(storageData: nil) == nil)
        #expect(TableColumnCustomization<InventoryItem>(storageData: Data("x".utf8)) == nil)
    }

    @Test("Customization ids stay stable, as saved layouts refer to them")
    func stableIDs() {
        #expect(InventoryTableColumn.allCases.map(\.rawValue) == [
            "room", "brand", "category", "owner", "price", "quantity", "value", "purchased", "added",
            "warrantyUntil"
        ])
    }
}
