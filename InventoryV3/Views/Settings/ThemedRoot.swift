//
//  ThemedRoot.swift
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

/// Applies the chosen theme and appearance to everything below it: accent tint, colour scheme and
/// the `theme` environment value.
private struct ThemedRoot: ViewModifier {
    let manager: ThemeManager

    func body(content: Content) -> some View {
        content
            .environment(manager)
            .environment(\.theme, manager.theme)
            .tint(manager.theme.accent)
            .macWindowTint(manager.theme.accent)
            .preferredColorScheme(manager.appearance.colorScheme)
    }
}

extension View {
    /// Makes `manager`'s theme and appearance apply to this view hierarchy.
    func themed(by manager: ThemeManager) -> some View {
        modifier(ThemedRoot(manager: manager))
    }
}
