//
//  SymbolTile.swift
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

/// One symbol in the picker; filled with the chosen colour while it is selected.
struct SymbolTile: View {
    let name: String
    let isSelected: Bool
    let tint: Color
    let action: () -> Void

    @ScaledMetric(relativeTo: .title2) private var size: CGFloat = 48

    var body: some View {
        Button(action: action) {
            Image(systemName: name)
                .font(.title2)
                .frame(width: size, height: size)
                .background(isSelected ? tint : Color.secondary.opacity(0.15), in: .rect(cornerRadius: 10))
                .foregroundStyle(isSelected ? .white : .primary)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text(verbatim: name.replacing(".", with: " ")))
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
