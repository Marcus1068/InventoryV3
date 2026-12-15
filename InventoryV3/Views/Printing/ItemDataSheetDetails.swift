//
//  ItemDataSheetDetails.swift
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

/// Every detail of an item on its data sheet; rows without a value are left out.
struct ItemDataSheetDetails: View {
    let item: InventoryItem
    let includesReceipt: Bool

    private var warranty: String? {
        guard item.warrantyMonths > 0 else { return nil }
        let months = String(localized: "\(item.warrantyMonths) months")
        guard let end = item.warrantyEnd else { return months }
        return "\(months), \(String(localized: "until \(end.formatted(date: .numeric, time: .omitted))"))"
    }

    private var receipt: String {
        if !item.hasReceipt {
            String(localized: "No Receipt")
        } else if includesReceipt {
            String(localized: "Attached")
        } else {
            String(localized: "Stored in the App")
        }
    }

    var body: some View {
        Grid(alignment: .leading, horizontalSpacing: 16, verticalSpacing: 5) {
            DamageClaimDetailRow(label: "Room", value: item.room?.name)
            DamageClaimDetailRow(label: "Category", value: item.category?.name)
            DamageClaimDetailRow(label: "Brand", value: item.brand?.name)
            DamageClaimDetailRow(label: "Owner", value: item.owner?.name)
            DamageClaimDetailRow(label: "Serial Number", value: item.serialNumber)
            DamageClaimDetailRow(
                label: "Purchased",
                value: item.purchaseDate?.formatted(date: .numeric, time: .omitted)
            )
            DamageClaimDetailRow(label: "Warranty", value: warranty)
            DamageClaimDetailRow(label: "Added", value: item.dateAdded.formatted(date: .numeric, time: .omitted))
            DamageClaimDetailRow(label: "Receipt", value: receipt)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
