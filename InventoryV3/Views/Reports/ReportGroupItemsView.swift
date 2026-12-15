//
//  ReportGroupItemsView.swift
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

/// The items of one room, category, owner or brand from the statistics, the most valuable first.
struct ReportGroupItemsView: View {
    let group: ReportGroup

    var body: some View {
        List {
            Section {
                ForEach(group.items.sorted { $0.price > $1.price }) { item in
                    NavigationLink(value: item) {
                        ReportListRow(item: item) {
                            Text(item.price, format: .currency(code: InventoryItemPresentation.currencyCode))
                                .monospacedDigit()
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            } footer: {
                Text("""
                    ^[\(group.items.count) item](inflect: true) · \
                    \(group.totalPrice, format: .currency(code: InventoryItemPresentation.currencyCode))
                    """)
            }
        }
        .navigationTitle(group.title)
        .themedBackground()
    }
}
