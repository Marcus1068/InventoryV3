//
//  InventoryRoomSectionHeader.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 09.03.26.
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

/// Pinned header of a room section. While pinned it sits over scrolled cards, so it has a solid
/// backdrop across the full width (including the gap above it) instead of see-through glass.
struct InventoryRoomSectionHeader: View {
    let room: Room?
    let itemCount: Int

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Environment(\.theme) private var theme

    var body: some View {
        let isStacked = dynamicTypeSize.isAccessibilitySize
        HStack(spacing: 10) {
            RoomHeaderIcon(room: room)
            // At accessibility sizes the count goes below the name so the name is not hyphenated.
            let layout = isStacked
                ? AnyLayout(VStackLayout(alignment: .leading))
                : AnyLayout(HStackLayout())
            layout {
                Text(room?.name ?? String(localized: "Unassigned"))
                    .bold()
                if !isStacked {
                    Spacer()
                }
                Text("^[\(itemCount) item](inflect: true)")
                    .foregroundStyle(.secondary)
                    .font(.subheadline)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(theme.surface, in: .rect(cornerRadius: 12))
        .padding(.horizontal)
        .padding(.top, 8)
        .padding(.bottom, 4)
        .background(theme.background)
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isHeader)
    }
}

/// The room photo as a small circle, or its symbol.
private struct RoomHeaderIcon: View {
    let room: Room?

    @ScaledMetric(relativeTo: .body) private var size: CGFloat = 28

    var body: some View {
        if let data = room?.photoData, let uiImage = UIImage(data: data) {
            Image(uiImage: uiImage)
                .resizable()
                .scaledToFill()
                .frame(width: size, height: size)
                .clipShape(.circle)
                .accessibilityHidden(true)
        } else {
            Image(systemName: room?.displaySymbolName ?? "house")
                .foregroundStyle(
                    SymbolColor.color(named: room?.symbolColor).map { AnyShapeStyle($0) } ?? AnyShapeStyle(.secondary)
                )
                .accessibilityHidden(true)
        }
    }
}
