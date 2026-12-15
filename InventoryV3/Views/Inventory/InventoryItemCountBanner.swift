//
//  InventoryItemCountBanner.swift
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

/// The item count and total value below the filters on iPhone.
struct InventoryItemCountBanner: View {
    let total: Int
    let filtered: Int
    let isFiltered: Bool
    let filteredPrice: Double
    let totalPrice: Double

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    private var currencyCode: String {
        Locale.current.currency?.identifier ?? "USD"
    }

    var body: some View {
        // At accessibility sizes the parts go on separate lines instead of hyphenating mid-word.
        let isStacked = dynamicTypeSize.isAccessibilitySize
        let layout = isStacked
            ? AnyLayout(VStackLayout(alignment: .leading))
            : AnyLayout(HStackLayout())
        layout {
            if isFiltered {
                Text("\(filtered) of ^[\(total) item](inflect: true)")
            } else {
                Text("^[\(total) item](inflect: true)")
            }
            if !isStacked {
                Text("·")
                    .foregroundStyle(.tertiary)
            }
            Text("Overall sum:")
            Text(isFiltered ? filteredPrice : totalPrice, format: .currency(code: currencyCode))
                .monospacedDigit()
                .lineLimit(1)
                .minimumScaleFactor(0.7)
            if !isStacked {
                Spacer()
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .font(.subheadline)
        .foregroundStyle(.secondary)
        .padding(.horizontal)
        .padding(.vertical, 6)
    }
}
