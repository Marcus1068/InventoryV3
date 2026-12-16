//
//  InventoryValueIntent.swift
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

/// Tells the value of the inventory, or of one room.
struct InventoryValueIntent: AppIntent {
    static let title: LocalizedStringResource = "Inventory Value"
    static let description = IntentDescription(
        "Tells the total value of your inventory: purchase price times quantity of every item."
    )

    @Parameter(title: "Room", description: "Leave empty for the whole inventory.")
    var room: RoomEntity?

    static var parameterSummary: some ParameterSummary {
        Summary("Value of \(\.$room)")
    }

    @MainActor
    func perform() async throws -> some ReturnsValue<Double> & ProvidesDialog {
        let items = InventoryIntentData.items(inRoom: room?.name)
        let total = items.totalPrice
        let value = total.formatted(.currency(code: InventoryItemPresentation.currencyCode))
        let count = items.count
        let dialog: IntentDialog = if let room {
            "\(room.name) is worth \(value) (\(count) items)."
        } else {
            "Your inventory is worth \(value) (\(count) items)."
        }
        return .result(value: total, dialog: dialog)
    }
}
