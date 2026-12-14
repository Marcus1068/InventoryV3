//
//  InventoryGridItemView.swift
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

/// An inventory tile: the photo card normally, the full-width row at accessibility text sizes.
struct InventoryGridItemView: View {
    let item: InventoryItem

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        Group {
            if dynamicTypeSize.isAccessibilitySize {
                InventoryItemRow(item: item)
            } else {
                InventoryItemCard(item: item)
            }
        }
        #if !targetEnvironment(macCatalyst)
        .hoverEffect()
        #endif
    }
}
