//
//  ItemWindowDoubleClick.swift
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

/// Opens the item in a window of its own on double-click, like the Finder. A single click
/// still reaches the table and selects the row. Nothing changes on iPhone and iPad.
private struct ItemWindowDoubleClick: ViewModifier {
    let itemID: InventoryItem.ID

    @Environment(\.openWindow) private var openWindow

    func body(content: Content) -> some View {
        #if targetEnvironment(macCatalyst)
        content
            .frame(maxWidth: .infinity, alignment: .leading)
            .contentShape(.rect)
            // A tap count is needed here, so this is a gesture rather than a Button.
            .simultaneousGesture(
                TapGesture(count: 2).onEnded {
                    openWindow(value: itemID)
                }
            )
        #else
        content
        #endif
    }
}

extension View {
    /// Opens the item in its own window on double-click (Mac only).
    func opensItemWindowOnDoubleClick(_ itemID: InventoryItem.ID) -> some View {
        modifier(ItemWindowDoubleClick(itemID: itemID))
    }
}
