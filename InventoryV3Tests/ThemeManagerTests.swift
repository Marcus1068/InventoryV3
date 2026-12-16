//
//  ThemeManagerTests.swift
//  InventoryV3Tests
//
//  Created by Marcus Deuß on 15.12.26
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

import Foundation
import SwiftUI
import Testing
import UIKit
@testable import InventoryV3

@Suite("Theme manager")
struct ThemeManagerTests {
    /// A throwaway defaults domain per test, so tests neither see nor change the app's settings.
    let defaults: UserDefaults

    init() throws {
        let suite = "ThemeManagerTests.\(UUID().uuidString)"
        defaults = try #require(UserDefaults(suiteName: suite))
    }

    @Test("Without stored values: standard theme, system appearance")
    func defaultsToStandard() {
        let manager = ThemeManager(defaults: defaults)
        #expect(manager.theme == .standard)
        #expect(manager.appearance == .system)
    }

    @Test("Choices are stored and read back by a new manager", arguments: AppTheme.allCases)
    func persistsTheme(theme: AppTheme) {
        let manager = ThemeManager(defaults: defaults)
        manager.theme = theme
        manager.appearance = .dark

        let reloaded = ThemeManager(defaults: defaults)
        #expect(reloaded.theme == theme)
        #expect(reloaded.appearance == .dark)
    }

    @Test("Unknown stored values fall back to the defaults")
    func unknownValues() {
        defaults.set("neon", forKey: ThemeManager.Keys.theme)
        defaults.set("sepia", forKey: ThemeManager.Keys.appearance)
        let manager = ThemeManager(defaults: defaults)
        #expect(manager.theme == .standard)
        #expect(manager.appearance == .system)
    }

    @Test("Appearance maps to the forced colour scheme")
    func colorSchemes() {
        #expect(AppAppearance.system.colorScheme == nil)
        #expect(AppAppearance.light.colorScheme == .light)
        #expect(AppAppearance.dark.colorScheme == .dark)
    }

    @Test("Only the standard theme keeps the system list background")
    func listBackground() {
        #expect(!AppTheme.standard.replacesListBackground)
        for theme in AppTheme.allCases where theme != .standard {
            #expect(theme.replacesListBackground)
        }
    }

    @Test("Theme accents differ in light and dark, and from each other")
    func accentColors() {
        let custom = AppTheme.allCases.filter { $0 != .standard }
        let light = custom.map { $0.accent.resolve(in: environment(.light)) }
        let dark = custom.map { $0.accent.resolve(in: environment(.dark)) }

        #expect(Set(light.map(\.description)).count == custom.count)
        for (lightColor, darkColor) in zip(light, dark) {
            #expect(lightColor != darkColor)
        }
    }

    private func environment(_ scheme: ColorScheme) -> EnvironmentValues {
        var values = EnvironmentValues()
        values.colorScheme = scheme
        return values
    }
}

/// The theme colours meet the contrast minimums of the Human Interface Guidelines in every
/// variant: 4.5:1 normally and 7:1 with Increase Contrast. Uses UIKit only to resolve the asset
/// colours for a given appearance and contrast.
@Suite("Theme colour contrast")
struct ThemeContrastTests {
    nonisolated static let assetPrefixes = ["Ocean", "Forest", "Sunset", "Graphite"]

    struct Variant: CustomTestStringConvertible, Sendable {
        let style: UIUserInterfaceStyle
        let contrast: UIAccessibilityContrast
        var minimum: Double { contrast == .high ? 7 : 4.5 }
        var testDescription: String { "\(style == .dark ? "dark" : "light"), \(contrast == .high ? "high" : "normal")" }
    }

    nonisolated static let variants = [
        Variant(style: .light, contrast: .normal), Variant(style: .dark, contrast: .normal),
        Variant(style: .light, contrast: .high), Variant(style: .dark, contrast: .high)
    ]

    @Test("Accent is readable on background and surface, text is readable on the accent",
          arguments: assetPrefixes, variants)
    func contrast(prefix: String, variant: Variant) throws {
        let traits = UITraitCollection {
            $0.userInterfaceStyle = variant.style
            $0.accessibilityContrast = variant.contrast
        }
        func luminance(_ role: String) throws -> Double {
            let color = try #require(UIColor(named: prefix + role)).resolvedColor(with: traits)
            var red: CGFloat = 0, green: CGFloat = 0, blue: CGFloat = 0, alpha: CGFloat = 0
            #expect(color.getRed(&red, green: &green, blue: &blue, alpha: &alpha))
            func linear(_ value: CGFloat) -> Double {
                let value = Double(value)
                return value <= 0.039_28 ? value / 12.92 : pow((value + 0.055) / 1.055, 2.4)
            }
            return 0.2126 * linear(red) + 0.7152 * linear(green) + 0.0722 * linear(blue)
        }
        func ratio(_ first: Double, _ second: Double) -> Double {
            (max(first, second) + 0.05) / (min(first, second) + 0.05)
        }

        let accent = try luminance("Accent")
        #expect(ratio(accent, try luminance("Background")) >= variant.minimum)
        #expect(ratio(accent, try luminance("Surface")) >= variant.minimum)
        #expect(ratio(accent, try luminance("OnAccent")) >= variant.minimum)
    }
}
