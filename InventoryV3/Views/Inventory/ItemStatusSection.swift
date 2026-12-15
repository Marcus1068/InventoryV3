//
//  ItemStatusSection.swift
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

/// Whether the item is still owned, lent to someone, or gone, in the item form.
struct ItemStatusSection: View {
    @Binding var status: ItemStatusDraft

    var body: some View {
        Section {
            Picker("Status", selection: $status.disposal) {
                Text("Owned").tag(ItemDisposal?.none)
                ForEach(ItemDisposal.allCases) { disposal in
                    Text(disposal.title).tag(Optional(disposal))
                }
            }

            if let disposal = status.disposal {
                DatePicker("Date", selection: $status.disposalDate, in: ...Date.now, displayedComponents: .date)
                if disposal == .sold {
                    HStack {
                        Text("Sale Price")
                        Spacer()
                        TextField("0.00", value: $status.salePrice, format: .number.precision(.fractionLength(2)))
                            .multilineTextAlignment(.trailing)
                            .keyboardType(.decimalPad)
                    }
                }
            } else {
                Toggle("Lent Out", isOn: $status.isLent.animation())
                if status.isLent {
                    TextField("Lent To", text: $status.lentTo)
                        .textContentType(.name)
                    DatePicker("Since", selection: $status.lentDate, in: ...Date.now, displayedComponents: .date)
                    Toggle("Return Date", isOn: $status.hasReturnDate.animation())
                    if status.hasReturnDate {
                        DatePicker("Return By", selection: $status.returnDate, displayedComponents: .date)
                    }
                }
            }
        } header: {
            Text("Status")
        } footer: {
            if status.disposal != nil {
                Text("Items that are gone no longer count towards the total value and the reports.")
            } else if status.isLent {
                Text("You can be reminded on the return date. Turn reminders on in Settings.")
            }
        }
    }
}
