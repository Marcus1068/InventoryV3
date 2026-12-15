//
//  SymbolValue.swift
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

/// A value with its symbol in the item details, such as a room, brand, category or status.
///
/// Not a `Label`: as the content of a `LabeledContent` in a list, a `Label` made each row
/// several times taller than its text, leaving large gaps between the rows.
struct SymbolValue: View {
    let name: String
    let systemImage: String
    /// The colour chosen for the symbol; `nil` uses the tint.
    var color: Color?

    var body: some View {
        HStack {
            Image(systemName: systemImage)
                .foregroundStyle(color.map { AnyShapeStyle($0) } ?? AnyShapeStyle(.tint))
                .accessibilityHidden(true)
            Text(verbatim: name)
        }
    }
}
