//
//  SFSymbolPicker.swift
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
import SwiftData

/// Chooses the symbol and its colour for a room, brand or category. Shows the symbols already
/// used first, then every group, with the groups that suit `context` at the top, and can search
/// them by German or English words.
struct SFSymbolPicker: View {
    @Binding var selection: String
    @Binding var color: String?
    let context: SymbolPickerContext

    @State private var query = ""

    @Query private var rooms: [Room]
    @Query private var brands: [Brand]
    @Query private var categories: [ItemCategory]

    private var usedSymbols: [String] {
        let symbols: [String] = switch context {
        case .room: rooms.map(\.sfSymbol)
        case .brand: brands.map(\.sfSymbol)
        case .category: categories.map(\.sfSymbol)
        }
        return SymbolCatalog.mostUsed(symbols.filter { SystemSymbol.exists($0) })
    }

    var body: some View {
        let groups = SymbolCatalog.groups(for: context, matching: query)
        let tint = SymbolColor.color(named: color) ?? .accentColor
        ScrollView {
            LazyVStack(alignment: .leading, pinnedViews: .sectionHeaders) {
                if query.isEmpty {
                    SymbolColorRow(selection: $color)
                    if !usedSymbols.isEmpty {
                        SymbolGridSection(
                            title: "Already Used",
                            symbols: usedSymbols,
                            selection: $selection,
                            tint: tint
                        )
                    }
                }
                ForEach(groups, id: \.group) { found in
                    SymbolGridSection(
                        title: found.group.title,
                        symbols: found.entries.map(\.name),
                        selection: $selection,
                        tint: tint
                    )
                }
                if groups.isEmpty {
                    ContentUnavailableView.search(text: query)
                }
            }
            .padding()
        }
        .searchable(text: $query, prompt: Text("Search Symbols"))
        .navigationTitle("Choose Symbol")
        .themedBackground()
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    @Previewable @State var symbol = "sofa"
    @Previewable @State var color: String? = "orange"
    NavigationStack {
        SFSymbolPicker(selection: $symbol, color: $color, context: .room)
    }
    .modelContainer(.previewWithSampleData)
}
