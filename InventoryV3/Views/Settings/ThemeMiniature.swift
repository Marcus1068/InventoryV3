//
//  ThemeMiniature.swift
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

/// A tiny mock screen in a theme's colours: background, two cards and an accent dot.
/// Rendered in whatever colour scheme the environment has.
struct ThemeMiniature: View {
    let theme: AppTheme

    var body: some View {
        Rectangle()
            .fill(theme.background)
            .overlay {
                VStack(spacing: 4) {
                    ThemeMiniatureCard(theme: theme)
                    ThemeMiniatureCard(theme: theme)
                }
                .padding(6)
            }
    }
}

/// One card of the miniature: a surface with an accent dot and a text line.
private struct ThemeMiniatureCard: View {
    let theme: AppTheme

    var body: some View {
        RoundedRectangle(cornerRadius: 4)
            .fill(theme.surface)
            .overlay(alignment: .leading) {
                HStack(spacing: 3) {
                    Circle()
                        .fill(theme.accent)
                        .aspectRatio(1, contentMode: .fit)
                    Capsule()
                        .fill(.secondary.opacity(0.4))
                        .frame(height: 3)
                }
                .padding(4)
            }
    }
}
