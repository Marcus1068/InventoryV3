//
//  ItemsInRoomIntent.swift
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
import Foundation

/// Lists what is in a room.
struct ItemsInRoomIntent: AppIntent {
    static let title: LocalizedStringResource = "Items in Room"
    static let description = IntentDescription("Lists the items kept in a room.")

    @Parameter(title: "Room")
    var room: RoomEntity

    static var parameterSummary: some ParameterSummary {
        Summary("Items in \(\.$room)")
    }

    @MainActor
    func perform() async throws -> some ReturnsValue<[ItemEntity]> & ProvidesDialog {
        let items = InventoryIntentData.entities(inRoom: room.name)
        let dialog: IntentDialog = if items.isEmpty {
            "There is nothing in \(room.name) yet."
        } else {
            "In \(room.name): \(IntentListText.names(of: items))."
        }
        return .result(value: items, dialog: dialog)
    }
}
