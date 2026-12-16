//
//  LentItemsIntent.swift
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

/// Lists what is lent to someone, and to whom.
struct LentItemsIntent: AppIntent {
    static let title: LocalizedStringResource = "Lent Items"
    static let description = IntentDescription("Lists the items you lent to someone, and to whom.")

    @MainActor
    func perform() async throws -> some ReturnsValue<[ItemEntity]> & ProvidesDialog {
        let items = InventoryIntentData.lentItems()
        let dialog: IntentDialog = if items.isEmpty {
            "Nothing is lent right now."
        } else {
            "Lent: \(IntentListText.lent(items))."
        }
        return .result(value: items, dialog: dialog)
    }
}
