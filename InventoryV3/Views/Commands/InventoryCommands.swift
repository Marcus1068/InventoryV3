//
//  InventoryCommands.swift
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

import SwiftUI

/// The menu bar of the Mac app, and of iPad with a keyboard. Menu items act on the main
/// window in front through its `WindowCommandCenter`; they are disabled when another
/// window, such as an item window, is in front.
struct InventoryCommands: Commands {
    @FocusedValue(\.windowCommands) private var commands
    @FocusedValue(\.reportPrint) private var reportPrint
    @Environment(\.openWindow) private var openWindow
    @Environment(\.openURL) private var openURL

    private var canNavigate: Bool { commands?.canNavigate ?? false }
    private var canActOnItem: Bool { commands?.canActOnItem ?? false }
    private var canSwitchLayout: Bool { commands?.canSwitchLayout ?? false }
    private var printShortcut: PrintShortcut {
        .target(hasReport: reportPrint != nil, hasSelectedItem: commands?.selectedItem != nil)
    }

    var body: some Commands {
        // The app's own About page, with What's New, in a window of its own on the Mac.
        // iPad keeps the system item, as it has no window to open.
        #if targetEnvironment(macCatalyst)
        CommandGroup(replacing: .appInfo) {
            Button("About Inventory App") {
                openWindow(value: AuxiliaryWindow.about)
            }
        }
        #endif

        CommandGroup(replacing: .appSettings) {
            SettingsCommand(commands: commands)
        }

        CommandGroup(replacing: .newItem) {
            Button("New Item") {
                commands?.send(.addItem)
            }
            .keyboardShortcut("n")
            .disabled(!(commands?.canAddItem ?? false))

            Menu("New") {
                ForEach(ManageDestination.allCases) { destination in
                    Button(destination.newTitle) {
                        commands?.send(.addCollection(destination))
                    }
                }
            }
            .disabled(!canNavigate)

            Divider()

            Button("New Window") {
                openWindow(id: AppWindow.main)
            }
            .keyboardShortcut("n", modifiers: [.command, .option])
        }

        CommandGroup(replacing: .importExport) {
            Button("Import CSV…") {
                commands?.send(.importCSV)
            }
            .keyboardShortcut("i", modifiers: [.command, .shift])
            .disabled(!canNavigate)

            Button("Export CSV…") {
                commands?.send(.exportCSV)
            }
            .keyboardShortcut("e", modifiers: [.command, .shift])
            .disabled(!canNavigate)
        }

        // ⌘P prints what is in front: the report on screen, otherwise the selected item's
        // data sheet, otherwise it opens the inventory report, which then moves to ⇧⌘P.
        CommandGroup(replacing: .printItem) {
            if let reportPrint {
                Button("Print Report…") {
                    reportPrint.perform()
                }
                .keyboardShortcut("p")
            }

            if let item = commands?.selectedItem {
                Button("Print Data Sheet…") {
                    ItemPrinter.perform(.dataSheet, for: item)
                }
                .keyboardShortcut(printShortcut == .dataSheet ? KeyboardShortcut("p") : nil)
            }

            Button("Inventory Report…") {
                commands?.send(.showReport)
            }
            .keyboardShortcut("p", modifiers: printShortcut == .inventoryReport ? .command : [.command, .shift])
            .disabled(!canNavigate)
        }

        CommandGroup(after: .pasteboard) {
            Divider()
            Button("Find Item") {
                commands?.send(.focusSearch)
            }
            .keyboardShortcut("f")
            .disabled(!(commands?.canAddItem ?? false))
        }

        CommandMenu("Item") {
            Button("Edit Item") {
                commands?.send(.editItem)
            }
            .keyboardShortcut("e")
            .disabled(!canActOnItem)

            Button("Duplicate Item") {
                commands?.send(.duplicateItem)
            }
            .keyboardShortcut("d")
            .disabled(!canActOnItem)

            Button("Open in New Window") {
                if let item = commands?.selectedItem {
                    openWindow(value: item.id)
                }
            }
            .keyboardShortcut("o")
            .disabled(!canActOnItem)

            Menu("Print") {
                if let item = commands?.selectedItem {
                    ForEach(ItemPrintJob.available(for: item)) { job in
                        Button(job.menuTitle) {
                            ItemPrinter.perform(job, for: item)
                        }
                    }
                }
            }
            .disabled(!canActOnItem)

            Divider()

            Button("Delete Item…") {
                commands?.send(.deleteItem)
            }
            .keyboardShortcut(.delete, modifiers: .command)
            .disabled(!canActOnItem)
        }

        CommandGroup(after: .toolbar) {
            Button("as Grid") {
                commands?.send(.setLayout(.grid))
            }
            .keyboardShortcut("1")
            .disabled(!canSwitchLayout || commands?.layoutMode == .grid)

            Button("as List") {
                commands?.send(.setLayout(.list))
            }
            .keyboardShortcut("2")
            .disabled(!canSwitchLayout || commands?.layoutMode == .list)

            Divider()

            Button(commands?.isInspectorPresented == true ? "Hide Inspector" : "Show Inspector") {
                commands?.toggleInspector()
            }
            .keyboardShortcut("i", modifiers: [.command, .option])
            .disabled(!(commands?.canToggleInspector ?? false))

            Menu("Columns") {
                ForEach(InventoryTableColumn.allCases) { column in
                    Toggle(isOn: columnBinding(column)) {
                        Text(column.title)
                    }
                }
            }
            .disabled(!(commands?.isTableVisible ?? false))
        }

        SidebarCommands()

        CommandGroup(replacing: .help) {
            Button("Inventory App Support") {
                openURL(AppLinks.support)
            }
            Button("Inventory App Website") {
                openURL(AppLinks.website)
            }
            Button("Privacy Policy") {
                openURL(AppLinks.privacyPolicy)
            }
        }
    }

    /// Shows or hides a column of the inventory table in the window in front.
    private func columnBinding(_ column: InventoryTableColumn) -> Binding<Bool> {
        Binding(
            get: { commands?.tableColumns.isShown(column) ?? true },
            set: { commands?.tableColumns.setShown(column, $0) }
        )
    }
}
