//
//  ItemStatusDetails.swift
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

import SwiftData
import SwiftUI

/// Who has the item, or where it went, in the item details. Shows nothing for an item at home.
struct ItemStatusDetails: View {
    let item: InventoryItem

    @Environment(\.modelContext) private var modelContext

    var body: some View {
        if let disposal = item.disposal {
            Section("Status") {
                LabeledContent("Status") {
                    SymbolValue(name: String(localized: disposal.title), systemImage: disposal.symbolName)
                }
                if let date = item.disposalDate {
                    LabeledContent("Date", value: date.formatted(date: .abbreviated, time: .omitted))
                }
                if let salePrice = item.salePrice {
                    LabeledContent("Sale Price") {
                        Text(salePrice, format: .currency(code: InventoryItemPresentation.currencyCode))
                    }
                }
            }
        } else if item.isLent {
            Section("Lent Out") {
                LabeledContent("Lent To", value: item.lentTo)
                if let lentDate = item.lentDate {
                    LabeledContent("Since", value: lentDate.formatted(date: .abbreviated, time: .omitted))
                }
                if let returnDate = item.returnDate {
                    LabeledContent("Return By") {
                        Text(returnDate, format: .dateTime.day().month().year())
                            .foregroundStyle(item.isReturnOverdue() ? Color.red : Color.secondary)
                    }
                }
                Button("Mark as Returned", systemImage: "arrow.uturn.backward") {
                    withAnimation {
                        item.markReturned()
                    }
                    // Saved right away so the change survives a quit and the return reminder is removed.
                    try? modelContext.save()
                }
            }
        }
    }
}
