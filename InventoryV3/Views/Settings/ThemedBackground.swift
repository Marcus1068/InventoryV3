//
//  ThemedBackground.swift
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

/// Puts the theme's background behind a screen. Applied once per navigation destination.
private struct ThemedBackground: ViewModifier {
    @Environment(\.theme) private var theme

    func body(content: Content) -> some View {
        // Always the same modifiers, only different values: switching themes must not change the
        // view's identity, or every screen would lose its state (scroll position, form input).
        content
            .scrollContentBackground(theme.replacesListBackground ? .hidden : .automatic)
            .containerBackground(theme.background, for: .navigation)
    }
}

extension View {
    /// Shows the active theme's background behind this screen, including lists and forms.
    func themedBackground() -> some View {
        modifier(ThemedBackground())
    }
}
