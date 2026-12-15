//
//  ReportKind.swift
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

/// The reports listed on the Reports page.
enum ReportKind: String, CaseIterable, Identifiable, Hashable {
    case inventory
    case warranty
    case statistics
    case completeness
    case claim

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .inventory: "Inventory Report"
        case .warranty: "Warranty Report"
        case .statistics: "Statistics"
        case .completeness: "Completeness"
        case .claim: "Damage Claim"
        }
    }

    var summary: LocalizedStringResource {
        switch self {
        case .inventory: "All or selected items with photos, prices and warranty"
        case .warranty: "Warranties ending soon, still running and ended"
        case .statistics: "Value by room, category, owner and brand"
        case .completeness: "Items missing a photo, price, serial number or receipt"
        case .claim: "Affected items with photos, details and receipts for your insurance"
        }
    }

    var symbolName: String {
        switch self {
        case .inventory: "doc.richtext.fill"
        case .warranty: "checkmark.shield.fill"
        case .statistics: "chart.bar.fill"
        case .completeness: "checklist"
        case .claim: "exclamationmark.triangle.fill"
        }
    }

    /// The two colors of the icon's gradient.
    var colors: [Color] {
        switch self {
        case .inventory: [Color(red: 0.22, green: 0.10, blue: 0.60), Color(red: 0.05, green: 0.32, blue: 0.78)]
        case .warranty: [Color(red: 0.05, green: 0.45, blue: 0.35), Color(red: 0.10, green: 0.62, blue: 0.55)]
        case .statistics: [Color(red: 0.80, green: 0.30, blue: 0.10), Color(red: 0.85, green: 0.20, blue: 0.45)]
        case .completeness: [Color(red: 0.30, green: 0.32, blue: 0.40), Color(red: 0.20, green: 0.40, blue: 0.70)]
        case .claim: [Color(red: 0.75, green: 0.12, blue: 0.15), Color(red: 0.90, green: 0.40, blue: 0.10)]
        }
    }
}
