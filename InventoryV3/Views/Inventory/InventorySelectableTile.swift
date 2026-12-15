//
//  InventorySelectableTile.swift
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

/// An inventory tile that is selected by clicking it, as in the Finder, instead of opening
/// the item: the inspector then shows it. Double-click opens the item in its own window.
/// Used on the Mac next to the sidebar.
struct InventorySelectableTile: View {
    let item: InventoryItem
    let isSelected: Bool
    let onSelect: () -> Void

    @Environment(\.theme) private var theme
    @State private var isHovered = false

    private var outline: some ShapeStyle {
        if isSelected {
            AnyShapeStyle(theme.accent)
        } else {
            AnyShapeStyle(.secondary.opacity(isHovered ? 0.6 : 0))
        }
    }

    var body: some View {
        InventoryGridItemView(item: item)
            .overlay {
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(outline, lineWidth: isSelected ? 3 : 1)
            }
            .onHover { isHovered = $0 }
            // Simultaneous, so the first click selects at once and a second one opens the window.
            .simultaneousGesture(TapGesture().onEnded(onSelect))
            .opensItemWindowOnDoubleClick(item.id)
            .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
            .accessibilityAction { onSelect() }
    }
}
