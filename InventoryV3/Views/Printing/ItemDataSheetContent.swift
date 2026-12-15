//
//  ItemDataSheetContent.swift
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

/// The body of an item's data sheet: photo and name, every detail, its status and remarks.
/// Each part is a view of its own, so a page break falls between them.
struct ItemDataSheetContent: View {
    let item: InventoryItem
    /// Whether the receipt's pages follow the data sheet.
    let includesReceipt: Bool

    var body: some View {
        ItemDataSheetHeader(item: item)
        ReportSectionHeader(title: String(localized: "Details"), symbolName: "list.bullet.rectangle")
        ItemDataSheetDetails(item: item, includesReceipt: includesReceipt)
        if let disposal = item.disposal {
            ReportSectionHeader(title: String(localized: "Status"), symbolName: disposal.symbolName)
            ItemDataSheetStatus(item: item)
        } else if item.isLent {
            ReportSectionHeader(title: String(localized: "Lent Out"), symbolName: "person.badge.clock")
            ItemDataSheetStatus(item: item)
        }
        if !item.remark.isEmpty {
            ReportSectionHeader(title: String(localized: "Remarks"), symbolName: "text.alignleft")
            Text(item.remark)
                .font(.caption)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}
