//
//  DamageClaimItemPicker.swift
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

/// Pick the items affected by a loss, with a search field.
struct DamageClaimItemPicker: View {
    let items: [InventoryItem]
    @Binding var claim: DamageClaim

    @State private var searchText = ""

    var body: some View {
        List {
            ForEach(items.filter { DamageClaim.item($0, matches: searchText) }) { item in
                let isChosen = claim.itemIDs.contains(item.id)
                Button {
                    claim.toggle(item)
                } label: {
                    ReportListRow(item: item, detail: item.roomName) {
                        Image(systemName: isChosen ? "checkmark.circle.fill" : "circle")
                            .font(.title3)
                            .foregroundStyle(isChosen ? AnyShapeStyle(.tint) : AnyShapeStyle(.tertiary))
                            .accessibilityHidden(true)
                    }
                    .contentShape(.rect)
                }
                .accessibilityAddTraits(isChosen ? .isSelected : [])
            }
        }
        .searchable(text: $searchText)
        .navigationTitle("Choose Items")
        .themedBackground()
        .toolbar {
            if !claim.itemIDs.isEmpty {
                Button("Clear") {
                    claim.itemIDs = []
                }
            }
        }
    }
}
