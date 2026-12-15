//
//  PlaceholderPalette.swift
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

/// Colours for items without a photo. Each category always gets the same colour,
/// on every device and across launches (unlike `hashValue`, which is seeded per launch).
enum PlaceholderPalette {
    static let colors: [Color] = [
        .blue, .indigo, .purple, .pink, .red, .orange,
        .yellow, .green, .mint, .teal, .cyan, .brown
    ]

    /// The palette index for `key`, or `nil` for an empty key (shown in gray).
    /// Keys are compared with `NameMatching`, so "Tools" and " tools" share a colour.
    static func index(for key: String) -> Int? {
        let normalized = NameMatching.key(for: key)
        guard !normalized.isEmpty else { return nil }
        // djb2 string hash, stable across launches
        let hash = normalized.unicodeScalars.reduce(UInt64(5381)) { ($0 &* 33) &+ UInt64($1.value) }
        return Int(hash % UInt64(colors.count))
    }

    static func color(for key: String) -> Color {
        index(for: key).map { colors[$0] } ?? .gray
    }

    /// The colour the user chose (a `SymbolColor` raw value), otherwise the one for `key`.
    static func color(for key: String, chosen: String?) -> Color {
        SymbolColor.color(named: chosen) ?? color(for: key)
    }
}
