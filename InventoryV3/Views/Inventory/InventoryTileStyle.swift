//
//  InventoryTileStyle.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 14.12.26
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

/// The shared look of inventory cards and rows: the theme's surface with rounded corners and a soft
/// shadow. Deliberately not Liquid Glass: glass is for controls floating above content, and tiles are content.
private struct InventoryTileStyle: ViewModifier {
    @Environment(\.theme) private var theme

    func body(content: Content) -> some View {
        content
            .background(theme.surface)
            .clipShape(.rect(cornerRadius: 16))
            .shadow(color: .black.opacity(0.08), radius: 6, y: 2)
            .contentShape(.rect(cornerRadius: 16))
    }
}

extension View {
    /// Styles an inventory card or row tile.
    func inventoryTileStyle() -> some View {
        modifier(InventoryTileStyle())
    }
}
