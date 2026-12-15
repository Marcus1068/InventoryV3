//
//  ManagedCollectionCover.swift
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

/// The cover of a room, brand, category or owner: its picture, otherwise a monogram or its symbol
/// on a gradient. Each name always gets the same colour, and a category's colour matches the
/// placeholders of its items. Fills the space it is given; callers set the frame and clip it.
struct ManagedCollectionCover<Model: ManagedCollection>: View {
    let model: Model

    var body: some View {
        let color = PlaceholderPalette.color(for: model.name, chosen: model.symbolColor)
        if let data = model.coverImageData {
            CachedPhoto(data: data)
        } else if let monogram = model.coverMonogram {
            Rectangle()
                .fill(color.gradient)
                .overlay {
                    Text(verbatim: monogram)
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(.white)
                        .minimumScaleFactor(0.4)
                        .padding(4)
                }
                .accessibilityHidden(true)
        } else {
            InventoryItemPlaceholder(symbolName: model.displaySymbolName, color: color)
        }
    }
}
