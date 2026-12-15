//
//  DamageClaimItemDetails.swift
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

/// One affected item in the damage claim: a large photo and every detail an insurer asks for.
struct DamageClaimItemDetails: View {
    let item: InventoryItem
    let isAlternate: Bool

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            DamageClaimPhoto(item: item)
            VStack(alignment: .leading, spacing: 6) {
                HStack(alignment: .firstTextBaseline) {
                    Text(item.name.isEmpty ? String(localized: "Unnamed") : item.name)
                        .bold()
                    Spacer()
                    Text(item.price, format: .currency(code: InventoryItemPresentation.currencyCode))
                        .bold()
                }
                .font(.subheadline)
                Grid(alignment: .leading, horizontalSpacing: 12, verticalSpacing: 3) {
                    DamageClaimDetailRow(label: "Brand", value: item.brand?.name)
                    DamageClaimDetailRow(label: "Category", value: item.category?.name)
                    DamageClaimDetailRow(label: "Room", value: item.room?.name)
                    DamageClaimDetailRow(label: "Owner", value: item.owner?.name)
                    DamageClaimDetailRow(label: "Serial Number", value: item.serialNumber)
                    DamageClaimDetailRow(
                        label: "Purchased",
                        value: item.purchaseDate?.formatted(date: .numeric, time: .omitted)
                    )
                    DamageClaimDetailRow(
                        label: "Warranty",
                        value: item.warrantyEnd.map {
                            String(localized: "until \($0.formatted(date: .numeric, time: .omitted))")
                        }
                    )
                    DamageClaimDetailRow(label: "Remarks", value: item.remark)
                    DamageClaimDetailRow(
                        label: "Receipt",
                        value: item.pdfData == nil ? String(localized: "No Receipt") : String(localized: "Attached")
                    )
                }
            }
        }
        .padding(14)
        .background(isAlternate ? ReportStyle.stripe : .white)
    }
}
