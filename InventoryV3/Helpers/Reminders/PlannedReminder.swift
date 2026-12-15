//
//  PlannedReminder.swift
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

/// One local notification to schedule for an item.
struct PlannedReminder: Equatable {
    enum Kind: String {
        case warranty
        case itemReturn = "return"
    }

    /// All reminder identifiers start with this, so the app can replace its own and no others.
    static let identifierPrefix = "reminder."

    let kind: Kind
    let itemID: InventoryItem.ID
    let title: String
    let body: String
    /// When the notification appears: 9 in the morning on the reminder day.
    let date: Date

    var identifier: String { "\(Self.identifierPrefix)\(kind.rawValue).\(itemID.uuidString)" }
}
