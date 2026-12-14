//
//  ThemePicker.swift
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

/// Grid of all themes; tapping one makes it the app's theme.
struct ThemePicker: View {
    @Bindable var manager: ThemeManager

    @ScaledMetric(relativeTo: .body) private var minimumSwatchWidth: CGFloat = 130

    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: minimumSwatchWidth))]) {
            ForEach(AppTheme.allCases) { theme in
                ThemeSwatch(theme: theme, isSelected: manager.theme == theme) {
                    withAnimation {
                        manager.theme = theme
                    }
                }
            }
        }
        .padding(.vertical, 4)
    }
}
