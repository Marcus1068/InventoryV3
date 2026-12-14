//
//  InventoryItemPlaceholder.swift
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

/// Stand-in for a missing photo: the category symbol in white on a gradient of the category colour.
/// The symbol scales with the space it is given, so it works for large cards and small thumbnails.
struct InventoryItemPlaceholder: View {
    let symbolName: String
    let color: Color

    var body: some View {
        Rectangle()
            .fill(color.gradient)
            .overlay {
                Image(systemName: symbolName)
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle(.white)
                    .scaleEffect(0.4)
            }
            .accessibilityHidden(true)
    }
}

#Preview {
    InventoryItemPlaceholder(symbolName: "bolt", color: .indigo)
        .frame(width: 200, height: 150)
}
