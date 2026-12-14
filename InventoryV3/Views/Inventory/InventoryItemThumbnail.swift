//
//  InventoryItemThumbnail.swift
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

/// The item's photo, filling the space it is given, or a category placeholder when it has none.
/// Callers set the frame or aspect ratio and clip it.
struct InventoryItemThumbnail: View {
    let item: InventoryItem

    var body: some View {
        if let data = item.imageData {
            CachedPhoto(data: data)
        } else {
            let presentation = InventoryItemPresentation(item: item)
            InventoryItemPlaceholder(
                symbolName: presentation.placeholderSymbol,
                color: PlaceholderPalette.color(for: presentation.placeholderColorKey)
            )
        }
    }
}

/// Shows a photo from `ThumbnailCache`: immediately when cached, otherwise a neutral fill
/// while it is decoded in the background.
private struct CachedPhoto: View {
    let data: Data

    @State private var loaded: (key: String, image: UIImage)?

    var body: some View {
        let key = ImageFingerprint.key(for: data)
        let image = ThumbnailCache.shared.cachedThumbnail(forKey: key)
            ?? (loaded?.key == key ? loaded?.image : nil)
        Group {
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                Rectangle()
                    .fill(.quaternary)
            }
        }
        .accessibilityHidden(true)
        .task(id: key) {
            guard ThumbnailCache.shared.cachedThumbnail(forKey: key) == nil,
                  let image = await ThumbnailCache.shared.thumbnail(for: data, key: key) else { return }
            loaded = (key, image)
        }
    }
}
