//
//  InventoryItemBadges.swift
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

/// Small status markers for an item: active warranty and attached document.
/// `compact` shows icon-only glass badges for overlaying a photo; otherwise labelled icons for rows.
struct InventoryItemBadges: View {
    let presentation: InventoryItemPresentation
    var compact = true

    var body: some View {
        let hasWarranty = presentation.disposal == nil && presentation.hasActiveWarranty()
        if compact {
            GlassEffectContainer {
                HStack {
                    if let disposal = presentation.disposal {
                        CompactBadge(systemImage: disposal.symbolName, tint: .secondary)
                    }
                    if presentation.lentTo != nil {
                        CompactBadge(systemImage: "person.fill.badge.minus", tint: .orange)
                    }
                    if hasWarranty {
                        CompactBadge(systemImage: "checkmark.shield.fill", tint: .green)
                    }
                    if presentation.hasDocument {
                        CompactBadge(systemImage: "doc.fill", tint: .primary)
                    }
                }
            }
        } else {
            HStack {
                if let disposal = presentation.disposal {
                    Label {
                        Text(disposal.title)
                    } icon: {
                        Image(systemName: disposal.symbolName)
                    }
                    .foregroundStyle(.secondary)
                }
                if let lentTo = presentation.lentTo {
                    Label("Lent to \(lentTo)", systemImage: "person.fill.badge.minus")
                        .foregroundStyle(.orange)
                }
                if hasWarranty {
                    Label("Under warranty", systemImage: "checkmark.shield.fill")
                        .foregroundStyle(.green)
                }
                if presentation.hasDocument {
                    Label("Document", systemImage: "doc.fill")
                        .foregroundStyle(.secondary)
                }
            }
            .font(.caption)
        }
    }
}

/// An icon on a small glass circle. Decorative: the tile's accessibility label carries the meaning.
private struct CompactBadge: View {
    let systemImage: String
    let tint: Color

    var body: some View {
        Image(systemName: systemImage)
            .font(.caption)
            .foregroundStyle(tint)
            .padding(6)
            .glassEffect(.regular, in: .circle)
            .accessibilityHidden(true)
    }
}
