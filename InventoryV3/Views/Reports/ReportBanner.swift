//
//  ReportBanner.swift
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

/// The title band at the top of a report: logo, title, date, and the number and value of its items.
struct ReportBanner: View {
    let title: LocalizedStringResource
    let items: [InventoryItem]

    var body: some View {
        HStack(spacing: 16) {
            AppLogoView(size: 56)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.title2).bold()
                    .foregroundStyle(.white)
                Text(Date.now.formatted(date: .long, time: .omitted))
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.75))
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text("\(items.count) items")
                    .font(.title3).bold()
                    .foregroundStyle(.white)
                Text(items.totalPrice, format: .currency(code: InventoryItemPresentation.currencyCode))
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.75))
            }
        }
        .padding(20)
        .background(ReportStyle.banner)
    }
}
