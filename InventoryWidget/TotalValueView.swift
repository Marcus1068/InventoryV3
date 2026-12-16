//
//  TotalValueView.swift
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

/// The total value with the number of items and rooms; the small widget.
struct TotalValueView: View {
    let entry: InventoryOverviewEntry

    var body: some View {
        VStack(alignment: .leading) {
            Label("Inventory", systemImage: "shippingbox.fill")
                .font(.caption)
                .bold()
                .foregroundStyle(.tint)
            Spacer(minLength: 0)
            if entry.hasData {
                Text(entry.snapshot.totalValue, format: entry.snapshot.totalValueFormat)
                    .font(.title2)
                    .bold()
                    .minimumScaleFactor(0.6)
                    .lineLimit(1)
                Text("""
                    ^[\(entry.snapshot.itemCount) item](inflect: true) · \
                    ^[\(entry.snapshot.roomCount) room](inflect: true)
                    """)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            } else {
                Text("Open the app to show your inventory here.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }
}
