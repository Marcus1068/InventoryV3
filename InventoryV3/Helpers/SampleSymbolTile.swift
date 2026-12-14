//
//  SampleSymbolTile.swift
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

/// A white SF Symbol on a coloured square, rendered to an image as the photo of a sample item.
/// Square-cornered and opaque on purpose: JPEG has no transparency, so rounded corners would turn
/// black, and the views showing the photo round it themselves.
/// The fixed dimensions describe the bitmap that `SampleDataGenerator` produces; this view is never
/// shown in the UI, so Dynamic Type does not apply.
struct SampleSymbolTile: View {
    static let size: CGFloat = 200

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
                    .padding(Self.size * 0.3)
            }
            .frame(width: Self.size, height: Self.size)
    }
}

#Preview {
    SampleSymbolTile(symbolName: "laptopcomputer", color: .blue)
}
