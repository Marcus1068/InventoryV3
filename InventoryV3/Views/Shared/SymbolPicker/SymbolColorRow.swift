//
//  SymbolColorRow.swift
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

/// The colours a symbol can have, as a row of swatches. The first swatch, "Automatic", clears
/// the choice so the colour follows the name as before.
struct SymbolColorRow: View {
    @Binding var selection: String?

    var body: some View {
        VStack(alignment: .leading) {
            Text("Color")
                .font(.headline)
                .accessibilityAddTraits(.isHeader)
            ScrollView(.horizontal) {
                HStack {
                    SymbolColorSwatch(
                        title: "Automatic",
                        fill: AnyShapeStyle(.conicGradient(
                            colors: [.red, .yellow, .green, .blue, .purple, .red],
                            center: .center
                        )),
                        isSelected: selection == nil
                    ) {
                        selection = nil
                    }
                    ForEach(SymbolColor.allCases) { color in
                        SymbolColorSwatch(
                            title: color.title,
                            fill: AnyShapeStyle(color.color),
                            isSelected: selection == color.rawValue
                        ) {
                            selection = color.rawValue
                        }
                    }
                }
                .padding(.vertical, 4)
            }
            .scrollIndicators(.hidden)
        }
        .padding(.bottom)
    }
}
