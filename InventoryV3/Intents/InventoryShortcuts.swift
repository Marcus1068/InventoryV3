//
//  InventoryShortcuts.swift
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

import AppIntents

/// The phrases that work with Siri and appear in Shortcuts and Spotlight without setup.
nonisolated struct InventoryShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: InventoryValueIntent(),
            phrases: [
                "What is my \(.applicationName) worth",
                "Inventory value in \(.applicationName)",
                "How much is my \(.applicationName) worth"
            ],
            shortTitle: "Inventory Value",
            systemImageName: "eurosign.circle"
        )
        AppShortcut(
            intent: ItemsInRoomIntent(),
            phrases: [
                "What is in the \(\.$room) in \(.applicationName)",
                "Show \(\.$room) in \(.applicationName)",
                "Items in a room in \(.applicationName)"
            ],
            shortTitle: "Items in Room",
            systemImageName: "house"
        )
        AppShortcut(
            intent: ExpiringWarrantiesIntent(),
            phrases: [
                "Which warranties end soon in \(.applicationName)",
                "Expiring warranties in \(.applicationName)"
            ],
            shortTitle: "Expiring Warranties",
            systemImageName: "checkmark.shield"
        )
        AppShortcut(
            intent: LentItemsIntent(),
            phrases: [
                "What have I lent in \(.applicationName)",
                "Lent items in \(.applicationName)"
            ],
            shortTitle: "Lent Items",
            systemImageName: "person.2"
        )
        AppShortcut(
            intent: AddItemIntent(),
            phrases: [
                "Add an item to \(.applicationName)",
                "New item in \(.applicationName)"
            ],
            shortTitle: "Add Item",
            systemImageName: "plus.circle"
        )
        AppShortcut(
            intent: OpenItemIntent(),
            phrases: [
                "Open \(\.$target) in \(.applicationName)",
                "Show an item in \(.applicationName)"
            ],
            shortTitle: "Open Item",
            systemImageName: "shippingbox"
        )
    }
}
