//
//  SymbolGridSection.swift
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

/// A heading and a grid of symbols to choose from.
struct SymbolGridSection: View {
    let title: LocalizedStringResource
    let symbols: [String]
    @Binding var selection: String
    let tint: Color

    private let columns = [GridItem(.adaptive(minimum: 56))]

    var body: some View {
        Section {
            LazyVGrid(columns: columns) {
                ForEach(symbols, id: \.self) { symbol in
                    SymbolTile(name: symbol, isSelected: selection == symbol, tint: tint) {
                        selection = symbol
                    }
                }
            }
            .padding(.bottom)
        } header: {
            Text(title)
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.vertical, 6)
                .background(.bar)
                .accessibilityAddTraits(.isHeader)
        }
    }
}
