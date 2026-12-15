//
//  SidebarDestination.swift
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
import SwiftData

/// An entry of the app sidebar, shown instead of the tab bar in regular width (iPad, Mac).
enum SidebarDestination: Hashable, Codable {
    case allItems
    case room(PersistentIdentifier)
    case manage(ManageDestination)
    case reports
    case dataTransfer
    case settings

    /// Whether the destination is an inventory page: all items or one room.
    var isInventory: Bool {
        switch self {
        case .allItems, .room: true
        default: false
        }
    }

    /// The destination encoded for `@SceneStorage`, which cannot store enums with payloads.
    var storageData: Data? {
        try? JSONEncoder().encode(self)
    }

    /// Decodes a destination saved with `storageData`. Nil for missing or unreadable data.
    init?(storageData: Data?) {
        guard let storageData,
              let destination = try? JSONDecoder().decode(Self.self, from: storageData) else {
            return nil
        }
        self = destination
    }
}
