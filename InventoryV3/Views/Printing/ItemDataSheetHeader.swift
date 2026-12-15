//
//  ItemDataSheetHeader.swift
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

/// The top of an item's data sheet: the photo, name, brand and category, and price.
struct ItemDataSheetHeader: View {
    let item: InventoryItem

    private var subtitle: String {
        [item.brand?.name, item.category?.name]
            .compactMap(\.self)
            .filter { !$0.isEmpty }
            .joined(separator: " · ")
    }

    var body: some View {
        HStack(alignment: .top, spacing: 18) {
            DamageClaimPhoto(item: item, size: 200)
            VStack(alignment: .leading, spacing: 6) {
                Text(item.name.isEmpty ? String(localized: "Unnamed") : item.name)
                    .font(.title2)
                    .bold()
                    .fixedSize(horizontal: false, vertical: true)
                if !subtitle.isEmpty {
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundStyle(ReportStyle.secondaryText)
                }
                Text(item.price, format: .currency(code: InventoryItemPresentation.currencyCode))
                    .font(.title3)
                    .bold()
                    .foregroundStyle(ReportStyle.accent)
            }
            Spacer(minLength: 0)
        }
        .padding(20)
    }
}
