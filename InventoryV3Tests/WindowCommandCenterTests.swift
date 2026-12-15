//
//  WindowCommandCenterTests.swift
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
import Testing
@testable import InventoryV3

@Suite("Menu bar commands")
struct WindowCommandCenterTests {
    @Test("A view takes only the commands it handles, and only once")
    func take() {
        let center = WindowCommandCenter()
        center.send(.importCSV)
        #expect(center.take { $0 == .showReport } == nil)
        #expect(center.pendingCommand == .importCSV)
        #expect(center.take { $0 == .importCSV } == .importCSV)
        #expect(center.pendingCommand == nil)
        #expect(center.take { _ in true } == nil)
    }

    @Test("A newer command replaces one no view has taken")
    func replace() {
        let center = WindowCommandCenter()
        center.send(.addItem)
        center.send(.addCollection(.brands))
        #expect(center.take { $0 == .addCollection(.brands) } == .addCollection(.brands))
    }

    @Test("Without the sidebar, only the visible inventory can add items")
    func enablementWithoutSidebar() {
        let center = WindowCommandCenter()
        #expect(!center.canAddItem)
        #expect(!center.canNavigate)
        center.isInventoryVisible = true
        #expect(center.canAddItem)
        #expect(!center.canNavigate)
    }

    @Test("With the sidebar, every page can be brought up")
    func enablementWithSidebar() {
        let center = WindowCommandCenter()
        center.usesSidebar = true
        #expect(center.canAddItem)
        #expect(center.canNavigate)
    }

    @Test("Item commands need a selected item, layout commands a switchable inventory")
    func itemAndLayout() throws {
        let store = try TestModelStore()
        let center = WindowCommandCenter()
        #expect(!center.canActOnItem)
        #expect(!center.canSwitchLayout)
        center.selectedItem = store.item("Lamp")
        center.layoutMode = .grid
        #expect(center.canActOnItem)
        #expect(center.canSwitchLayout)
    }

    @Test("The inspector item follows the inspection")
    func inspector() {
        let center = WindowCommandCenter()
        #expect(!center.canToggleInspector)
        let inspection = InventoryInspection()
        center.inspection = inspection
        inspection.isAvailable = true
        #expect(center.canToggleInspector)
        #expect(center.isInspectorPresented)
        center.toggleInspector()
        #expect(!center.isInspectorPresented)
        #expect(!inspection.isShown)
        center.toggleInspector()
        #expect(center.isInspectorPresented)
    }
}
