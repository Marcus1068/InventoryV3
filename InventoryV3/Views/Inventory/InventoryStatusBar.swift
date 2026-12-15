//
//  InventoryStatusBar.swift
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

/// A status bar along the bottom of the inventory, as in the Finder: the number and value of
/// the items shown. Used on the Mac, where the navigation subtitle does not appear.
struct InventoryStatusBar: View {
    let summary: AttributedString

    @Environment(\.theme) private var theme

    var body: some View {
        VStack(spacing: 0) {
            Divider()
            Text(summary)
                .font(.callout)
                .foregroundStyle(.secondary)
                .monospacedDigit()
                .frame(maxWidth: .infinity)
                .padding(.vertical, 6)
        }
        // Only behind the bar itself, not into the safe area below it.
        .background(theme.background, ignoresSafeAreaEdges: [])
    }
}
