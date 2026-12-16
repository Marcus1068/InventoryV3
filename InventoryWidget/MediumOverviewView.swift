//
//  MediumOverviewView.swift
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

/// The total value next to the next warranty that ends and the number of lent items.
struct MediumOverviewView: View {
    let entry: InventoryOverviewEntry

    var body: some View {
        HStack(alignment: .top) {
            TotalValueView(entry: entry)
            if entry.hasData {
                Divider()
                VStack(alignment: .leading) {
                    OverviewSectionTitle(title: "Warranty Ends", systemImage: "checkmark.shield")
                    if let next = entry.expiringWarranties.first {
                        OverviewEntryRow(entry: next, style: .warranty)
                    } else {
                        Text("None in the next weeks")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer(minLength: 0)
                    OverviewSectionTitle(title: "Lent", systemImage: "person.2")
                    Text("^[\(entry.snapshot.lentItems.count) item](inflect: true)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
}
