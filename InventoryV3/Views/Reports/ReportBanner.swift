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

/// The title card at the top of a report: logo, title and date on the left, the name and
/// address from Settings > Profile on the right.
struct ReportBanner: View {
    let title: LocalizedStringResource
    var ownerName = ""
    var ownerAddress = ""

    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            AppLogoView(size: 52)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.title2).bold()
                    .foregroundStyle(ReportStyle.accent)
                Text(Date.now.formatted(date: .long, time: .omitted))
                    .font(.subheadline)
                    .foregroundStyle(ReportStyle.secondaryText)
            }
            .frame(maxHeight: .infinity)

            Spacer()

            if !ownerName.isEmpty || !ownerAddress.isEmpty {
                VStack(alignment: .trailing, spacing: 2) {
                    if !ownerName.isEmpty {
                        Text(ownerName)
                            .font(.subheadline).bold()
                    }
                    if !ownerAddress.isEmpty {
                        Text(ownerAddress)
                            .font(.caption)
                            .foregroundStyle(ReportStyle.secondaryText)
                            .multilineTextAlignment(.trailing)
                            .lineLimit(4)
                    }
                }
            }
        }
        .foregroundStyle(ReportStyle.ink)
        .fixedSize(horizontal: false, vertical: true)
        .padding(20)
        .background(ReportStyle.banner, in: .rect(cornerRadius: 14))
        .overlay {
            RoundedRectangle(cornerRadius: 14)
                .strokeBorder(ReportStyle.hairline)
        }
    }
}
