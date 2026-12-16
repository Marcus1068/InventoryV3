//
//  AccessoryOverviewView.swift
//  InventoryWidget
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

import SwiftUI
import WidgetKit

/// The Lock Screen widget: total value and the next warranty that ends.
struct AccessoryOverviewView: View {
    let entry: InventoryOverviewEntry

    var body: some View {
        VStack(alignment: .leading) {
            Label("Inventory", systemImage: "shippingbox.fill")
                .font(.caption)
                .widgetAccentable()
            Text(entry.snapshot.totalValue, format: entry.snapshot.totalValueFormat)
                .font(.headline)
            if let next = entry.expiringWarranties.first, let date = next.date {
                Text("\(next.name) · \(date, format: .dateTime.day().month(.abbreviated))")
                    .font(.caption)
                    .lineLimit(1)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
