//
//  ItemDataSheetStatus.swift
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

/// Where a sold, given away or lent item is, on its data sheet.
struct ItemDataSheetStatus: View {
    let item: InventoryItem

    var body: some View {
        Grid(alignment: .leading, horizontalSpacing: 16, verticalSpacing: 5) {
            if let disposal = item.disposal {
                DamageClaimDetailRow(label: "Status", value: String(localized: disposal.title))
                DamageClaimDetailRow(label: "Date", value: item.disposalDate?.formatted(date: .numeric, time: .omitted))
                DamageClaimDetailRow(
                    label: "Sale Price",
                    value: item.salePrice?.formatted(.currency(code: InventoryItemPresentation.currencyCode))
                )
            } else {
                DamageClaimDetailRow(label: "Lent To", value: item.lentTo)
                DamageClaimDetailRow(label: "Since", value: item.lentDate?.formatted(date: .numeric, time: .omitted))
                DamageClaimDetailRow(
                    label: "Return By",
                    value: item.returnDate?.formatted(date: .numeric, time: .omitted)
                )
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
