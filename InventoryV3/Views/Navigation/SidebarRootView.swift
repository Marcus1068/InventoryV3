//
//  SidebarRootView.swift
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

import SwiftData
import SwiftUI

/// The app in regular width (iPad, Mac): a sidebar instead of the tab bar.
/// Each window remembers its sidebar entry.
struct SidebarRootView: View {
    @SceneStorage("sidebarSelection") private var storedSelection: Data?
    @SceneStorage("showsInventoryInspector") private var showsInspector = true
    @State private var selection: SidebarDestination? = .allItems
    @State private var inspection = InventoryInspection()
    @Environment(WindowCommandCenter.self) private var commands: WindowCommandCenter?

    var body: some View {
        NavigationSplitView {
            AppSidebar(selection: $selection)
                .remembersSidebarWidth()
        } detail: {
            // The id starts a fresh page, with its own navigation stack, for every sidebar entry.
            SidebarDetail(destination: selection)
                .id(selection)
        }
        // On the split view rather than the detail page, so the inspector is a full-height
        // trailing column. On the detail page it covered the table on the Mac.
        .inspector(isPresented: $inspection.isPresented) {
            InventoryInspector(selectedItems: inspection.selectedItems)
                .inspectorColumnWidth(min: 260, ideal: 320, max: 480)
        }
        .environment(inspection)
        .undoNoticeOverlay()
        .onAppear {
            if let restored = SidebarDestination(storageData: storedSelection) {
                selection = restored
            }
            inspection.isShown = showsInspector
            commands?.usesSidebar = true
            commands?.inspection = inspection
        }
        .onDisappear {
            commands?.usesSidebar = false
            commands?.inspection = nil
        }
        .onChange(of: commands?.pendingCommand) { _, command in
            if let command {
                showPage(for: command)
            }
        }
        .onChange(of: selection) { _, newSelection in
            storedSelection = newSelection?.storageData
        }
        .onChange(of: inspection.isShown) { _, isShown in
            showsInspector = isShown
        }
    }

    /// Brings up the page that carries out a menu command; that page then takes the command.
    private func showPage(for command: WindowCommand) {
        switch command {
        case .addItem, .focusSearch:
            if !(selection?.isInventory ?? false) {
                selection = .allItems
            }
        case .addCollection(let list):
            selection = .manage(list)
        case .importCSV, .exportCSV:
            selection = .dataTransfer
        case .showReport:
            selection = .reports
        case .showSettings:
            _ = commands?.take { $0 == .showSettings }
            selection = .settings
        case .editItem, .duplicateItem, .deleteItem, .setLayout:
            break
        }
    }
}

#Preview {
    SidebarRootView()
        .themed(by: ThemeManager())
        .modelContainer(.previewWithSampleData)
}
