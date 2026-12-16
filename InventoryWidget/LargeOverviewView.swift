//
//  LargeOverviewView.swift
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

/// The total value with the lists of warranties that end soon and of lent items.
struct LargeOverviewView: View {
    let entry: InventoryOverviewEntry

    var body: some View {
        VStack(alignment: .leading) {
            TotalValueView(entry: entry)
                .frame(maxHeight: 80)
            if entry.hasData {
                Divider()
                OverviewSectionTitle(title: "Warranty Ends", systemImage: "checkmark.shield")
                if entry.expiringWarranties.isEmpty {
                    OverviewEmptyText(text: "None in the next weeks")
                } else {
                    ForEach(entry.expiringWarranties.prefix(3)) { item in
                        OverviewEntryRow(entry: item, style: .warranty)
                    }
                }
                Divider()
                OverviewSectionTitle(title: "Lent", systemImage: "person.2")
                if entry.snapshot.lentItems.isEmpty {
                    OverviewEmptyText(text: "Nothing is lent")
                } else {
                    ForEach(entry.snapshot.lentItems.prefix(3)) { item in
                        OverviewEntryRow(entry: item, style: .lent)
                    }
                }
            }
            Spacer(minLength: 0)
        }
    }
}
