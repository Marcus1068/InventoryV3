//
//  DamageClaimIncidentDetails.swift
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

/// What happened and when, and the total value claimed.
struct DamageClaimIncidentDetails: View {
    let claim: DamageClaim
    let items: [InventoryItem]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Grid(alignment: .leading, horizontalSpacing: 16, verticalSpacing: 4) {
                DamageClaimDetailRow(label: "Type of Loss", value: String(localized: claim.incident.title))
                DamageClaimDetailRow(label: "Date", value: claim.date.formatted(date: .long, time: .omitted))
                DamageClaimDetailRow(
                    label: "Total Value",
                    value: items.totalPrice.formatted(.currency(code: InventoryItemPresentation.currencyCode))
                )
            }
            let description = claim.description.trimmingCharacters(in: .whitespacesAndNewlines)
            if !description.isEmpty {
                Text(description)
                    .font(.subheadline)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(.vertical, 14)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
