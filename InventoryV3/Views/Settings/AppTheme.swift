//
//  AppTheme.swift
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

/// An app-wide colour design. Every colour comes from the asset catalog with light, dark and
/// increased-contrast variants, so a theme adapts to the current appearance on its own.
/// Accents reach 4.5:1 against background and surface (7:1 with Increase Contrast), as the
/// Human Interface Guidelines require.
enum AppTheme: String, CaseIterable, Identifiable {
    case standard
    case ocean
    case forest
    case sunset
    case graphite

    var id: String { rawValue }

    var name: LocalizedStringResource {
        switch self {
        case .standard: "Standard"
        case .ocean: "Ocean"
        case .forest: "Forest"
        case .sunset: "Sunset"
        case .graphite: "Graphite"
        }
    }

    /// Tint for buttons, selections and other interactive elements.
    var accent: Color {
        switch self {
        case .standard: .accentColor
        case .ocean: Color(.oceanAccent)
        case .forest: Color(.forestAccent)
        case .sunset: Color(.sunsetAccent)
        case .graphite: Color(.graphiteAccent)
        }
    }

    /// Text and symbols on a filled accent area, such as a selected filter chip. White in light mode;
    /// near-black in dark mode, where the accent is too bright for white text to reach 4.5:1.
    var onAccent: Color {
        switch self {
        case .standard: .white
        case .ocean: Color(.oceanOnAccent)
        case .forest: Color(.forestOnAccent)
        case .sunset: Color(.sunsetOnAccent)
        case .graphite: Color(.graphiteOnAccent)
        }
    }

    /// Background behind the content of every screen.
    var background: AnyShapeStyle {
        switch self {
        case .standard: AnyShapeStyle(.background)
        case .ocean: AnyShapeStyle(Color(.oceanBackground))
        case .forest: AnyShapeStyle(Color(.forestBackground))
        case .sunset: AnyShapeStyle(Color(.sunsetBackground))
        case .graphite: AnyShapeStyle(Color(.graphiteBackground))
        }
    }

    /// Surface of cards, tiles and headers that sit on `background`.
    var surface: AnyShapeStyle {
        switch self {
        case .standard: AnyShapeStyle(.background.secondary)
        case .ocean: AnyShapeStyle(Color(.oceanSurface))
        case .forest: AnyShapeStyle(Color(.forestSurface))
        case .sunset: AnyShapeStyle(Color(.sunsetSurface))
        case .graphite: AnyShapeStyle(Color(.graphiteSurface))
        }
    }

    /// Whether lists and forms drop their system background so `background` shows through.
    /// The standard theme keeps the familiar grouped system look.
    var replacesListBackground: Bool { self != .standard }
}
