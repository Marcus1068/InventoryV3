//
//  PDFPageHeader.swift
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

/// The header on every page of a report PDF.
struct PDFPageHeader: View {
    let title: LocalizedStringResource
    let pageIndex: Int
    let pageCount: Int

    var body: some View {
        HStack(spacing: 12) {
            AppLogoView(size: 32)

            VStack(alignment: .leading, spacing: 1) {
                Text(title)
                    .bold()
                    .font(.subheadline)
                    .foregroundStyle(.white)
                Text(Date.now.formatted(date: .long, time: .omitted))
                    .font(.caption2)
                    .foregroundStyle(.white.opacity(0.80))
            }

            Spacer()

            Text("Page \(pageIndex + 1) of \(pageCount)")
                .bold()
                .font(.subheadline)
                .foregroundStyle(.white)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(ReportStyle.banner)
    }
}
