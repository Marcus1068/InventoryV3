//
//  DamageClaimPhoto.swift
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

/// The item's photo in the damage claim, or its category symbol when it has none.
struct DamageClaimPhoto: View {
    let item: InventoryItem
    /// The side length of the square photo.
    var size: CGFloat = 140

    var body: some View {
        Group {
            if let data = item.imageData, let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
            } else {
                ZStack {
                    ReportStyle.accent.opacity(0.10)
                    Image(systemName: item.category?.displaySymbolName ?? "square.grid.2x2")
                        .font(.largeTitle)
                        .foregroundStyle(ReportStyle.accent)
                }
            }
        }
        .frame(width: size, height: size)
        .clipShape(.rect(cornerRadius: 8))
    }
}
