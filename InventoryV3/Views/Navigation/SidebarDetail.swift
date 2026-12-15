//
//  SidebarDetail.swift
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

/// The page for the entry picked in the app sidebar.
struct SidebarDetail: View {
    let destination: SidebarDestination?

    @Query(sort: \Room.name) private var rooms: [Room]

    var body: some View {
        switch destination {
        case .allItems, nil:
            InventoryGridView(usesSidebar: true)
        case .room(let roomID):
            // A room deleted elsewhere falls back to all items.
            InventoryGridView(
                room: rooms.first { $0.persistentModelID == roomID },
                usesSidebar: true
            )
        case .manage(let list):
            NavigationStack {
                ManageDetail(destination: list)
            }
        case .reports:
            ReportsView()
        case .dataTransfer:
            ExportImportView()
        case .settings:
            SettingsView()
        }
    }
}
