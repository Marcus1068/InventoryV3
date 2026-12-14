//
//  ThemeSwatch.swift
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

/// A selectable theme: its miniature in light and dark side by side, and its name.
struct ThemeSwatch: View {
    let theme: AppTheme
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack {
                HStack(spacing: 0) {
                    ThemeMiniature(theme: theme)
                        .environment(\.colorScheme, .light)
                    ThemeMiniature(theme: theme)
                        .environment(\.colorScheme, .dark)
                }
                .aspectRatio(1.4, contentMode: .fit)
                .clipShape(.rect(cornerRadius: 10))
                .overlay {
                    RoundedRectangle(cornerRadius: 10)
                        .strokeBorder(
                            isSelected ? theme.accent : .secondary.opacity(0.3),
                            lineWidth: isSelected ? 3 : 1
                        )
                }

                Label {
                    Text(theme.name)
                } icon: {
                    Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                        .foregroundStyle(isSelected ? theme.accent : .secondary)
                }
                .font(.subheadline)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            }
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(theme.name))
        .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
    }
}

#Preview {
    HStack {
        ThemeSwatch(theme: .ocean, isSelected: true) {}
        ThemeSwatch(theme: .sunset, isSelected: false) {}
    }
    .padding()
}
