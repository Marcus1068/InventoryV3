//
//  ReportSummary.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 17.12.26.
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

/// The key figures under a report's title: how many items, what they are worth, in how many
/// rooms, and how many are still under warranty.
struct ReportSummary: Equatable {
    let itemCount: Int
    let totalValue: Double
    let roomCount: Int
    let activeWarrantyCount: Int

    init(items: [InventoryItem], now: Date = .now) {
        itemCount = items.count
        totalValue = items.totalPrice
        roomCount = Set(items.compactMap { $0.room?.persistentModelID }).count
        activeWarrantyCount = items.count(where: { ($0.warrantyEnd ?? .distantPast) > now })
    }
}
