//
//  DamageClaimContent.swift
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

/// The body of the damage claim PDF: the incident, then every affected item in detail.
struct DamageClaimContent: View {
    let claim: DamageClaim
    let items: [InventoryItem]

    var body: some View {
        ReportSectionHeader(title: String(localized: "Incident"), symbolName: claim.incident.symbolName)
        DamageClaimIncidentDetails(claim: claim, items: items)
        ReportSectionHeader(
            title: String(localized: "Affected Items"),
            symbolName: "shippingbox",
            itemCount: items.count
        )
        ForEach(items.enumerated(), id: \.element.id) { index, item in
            DamageClaimItemDetails(item: item)
                .overlay(alignment: .bottom) {
                    if index < items.count - 1 {
                        ReportStyle.hairline
                            .frame(height: 0.5)
                    }
                }
        }
    }
}
