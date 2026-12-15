//
//  WindowCommandCenter.swift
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

import Foundation
import Observation
import SwiftUI

/// Connects the menu bar with one main window. The window's views report what they show,
/// which decides the menu items that are enabled; menu items send a `WindowCommand` that
/// the view able to carry it out takes.
@Observable
final class WindowCommandCenter {
    /// The request from a menu or keyboard shortcut that no view has taken yet.
    private(set) var pendingCommand: WindowCommand?

    /// Whether the window shows the app sidebar, which can bring up any page.
    var usesSidebar = false
    /// Whether the inventory page is on screen.
    var isInventoryVisible = false
    /// The layout of the inventory next to the sidebar, or nil if it cannot be switched now.
    var layoutMode: InventoryLayoutMode?
    /// The item that Edit, Duplicate and Delete act on.
    var selectedItem: InventoryItem?
    /// The window's inspector, next to the sidebar.
    var inspection: InventoryInspection?
    /// Whether the inventory table is on screen, so View > Columns applies to it.
    var isTableVisible = false
    /// The hidden columns of the window's inventory table.
    var tableColumns = TableColumnCustomization<InventoryItem>()

    var canAddItem: Bool { usesSidebar || isInventoryVisible }
    var canNavigate: Bool { usesSidebar }
    var canActOnItem: Bool { selectedItem != nil }
    var canSwitchLayout: Bool { layoutMode != nil }
    var canToggleInspector: Bool { inspection?.isAvailable ?? false }
    var isInspectorPresented: Bool { inspection?.isPresented ?? false }

    func toggleInspector() {
        inspection?.isShown = !isInspectorPresented
    }

    func send(_ command: WindowCommand) {
        pendingCommand = command
    }

    /// Hands the pending command to a view that handles it, and clears it.
    /// - Parameter handles: Whether the calling view carries out the command.
    /// - Returns: The command, or nil if there is none or the view does not handle it.
    func take(where handles: (WindowCommand) -> Bool) -> WindowCommand? {
        guard let command = pendingCommand, handles(command) else { return nil }
        pendingCommand = nil
        return command
    }
}
