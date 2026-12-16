//
//  ExpiringWarrantiesIntent.swift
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

/// Lists the items whose warranty ends soon.
struct ExpiringWarrantiesIntent: AppIntent {
    static let title: LocalizedStringResource = "Expiring Warranties"
    static let description = IntentDescription("Lists the items whose warranty ends within the next days.")

    @Parameter(title: "Days", default: 30, inclusiveRange: (1, 365))
    var days: Int

    static var parameterSummary: some ParameterSummary {
        Summary("Warranties ending within \(\.$days) days")
    }

    @MainActor
    func perform() async throws -> some ReturnsValue<[ItemEntity]> & ProvidesDialog {
        let items = InventoryIntentData.expiringWarranties(withinDays: days)
        let dialog: IntentDialog = if items.isEmpty {
            "No warranty ends within the next \(days) days."
        } else {
            "Warranty ending soon: \(IntentListText.names(of: items))."
        }
        return .result(value: items, dialog: dialog)
    }
}
