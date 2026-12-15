//
//  InventoryFilterChip.swift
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

/// A capsule button in the inventory filter bar.
struct InventoryFilterChip: View {
    let label: Text

    /// A chip with a localized title, such as "All Rooms".
    init(_ titleKey: LocalizedStringKey, isSelected: Bool, action: @escaping () -> Void) {
        self.init(label: Text(titleKey), isSelected: isSelected, action: action)
    }

    /// A chip showing user data verbatim, such as a room name.
    init(verbatim title: String, isSelected: Bool, action: @escaping () -> Void) {
        self.init(label: Text(verbatim: title), isSelected: isSelected, action: action)
    }

    private init(label: Text, isSelected: Bool, action: @escaping () -> Void) {
        self.label = label
        self.isSelected = isSelected
        self.action = action
    }
    let isSelected: Bool
    let action: () -> Void

    @Environment(\.theme) private var theme

    var body: some View {
        Button(action: action) {
            label
                .font(.subheadline)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    isSelected ? AnyShapeStyle(.tint) : AnyShapeStyle(.secondary.opacity(0.15)),
                    in: .capsule
                )
                .foregroundStyle(isSelected ? theme.onAccent : .primary)
        }
        .buttonStyle(.plain)
    }
}
