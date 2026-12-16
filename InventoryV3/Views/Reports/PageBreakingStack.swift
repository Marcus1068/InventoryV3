//
//  PageBreakingStack.swift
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

/// Stacks views from top to bottom like a `VStack` without spacing, but moves a view that a
/// page break would cut to the top of the next page. A view marked `keepsWithNext()` moves
/// along with the view after it, so a heading never ends a page.
struct PageBreakingStack: Layout {
    /// The height of the content on one page; zero or less turns page breaks off.
    let pageHeight: CGFloat
    /// The height of the content on the first page, if it differs from the others.
    var firstPageHeight: CGFloat?

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? PDFPageLayout.currentPageSize.width
        let heights = Self.heights(of: subviews, width: width)
        let offsets = Self.offsets(heights: heights, keepsWithNext: subviews.map { $0[KeepsWithNextKey.self] },
                                   pageHeight: pageHeight, firstPageHeight: firstPageHeight)
        return CGSize(width: width, height: zip(offsets, heights).map { $0 + $1 }.max() ?? 0)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let heights = Self.heights(of: subviews, width: bounds.width)
        let offsets = Self.offsets(heights: heights, keepsWithNext: subviews.map { $0[KeepsWithNextKey.self] },
                                   pageHeight: pageHeight, firstPageHeight: firstPageHeight)
        for (subview, offset) in zip(subviews, offsets) {
            subview.place(
                at: CGPoint(x: bounds.minX, y: bounds.minY + offset),
                proposal: ProposedViewSize(width: bounds.width, height: nil)
            )
        }
    }

    private static func heights(of subviews: Subviews, width: CGFloat) -> [CGFloat] {
        subviews.map { $0.sizeThatFits(ProposedViewSize(width: width, height: nil)).height }
    }

    /// The top of each view, given the views' heights. A view, or a view kept with the next
    /// one together with it, that would cross a page break starts on the next page instead,
    /// unless it is taller than a page or already starts at the top of one.
    static func offsets(
        heights: [CGFloat],
        keepsWithNext: [Bool],
        pageHeight: CGFloat,
        firstPageHeight: CGFloat? = nil
    ) -> [CGFloat] {
        let firstHeight = firstPageHeight ?? pageHeight
        var offsets: [CGFloat] = []
        var top: CGFloat = 0
        for (index, height) in heights.enumerated() {
            if pageHeight > 0 {
                var needed = height
                var next = index
                while next < heights.count - 1, keepsWithNext.indices.contains(next), keepsWithNext[next] {
                    next += 1
                    needed += heights[next]
                }
                let page = Self.page(containing: top, pageHeight: pageHeight, firstPageHeight: firstHeight)
                let used = top - page.start
                if used > 0.5, used + needed > page.height, needed <= pageHeight {
                    top = page.start + page.height
                }
            }
            offsets.append(top)
            top += height
        }
        return offsets
    }

    /// Where the page that `top` falls on starts, and how much content it holds.
    private static func page(
        containing top: CGFloat,
        pageHeight: CGFloat,
        firstPageHeight: CGFloat
    ) -> (start: CGFloat, height: CGFloat) {
        guard top >= firstPageHeight else { return (0, firstPageHeight) }
        let index = ((top - firstPageHeight) / pageHeight).rounded(.down)
        return (firstPageHeight + index * pageHeight, pageHeight)
    }
}

/// Marks a view that should stay on the same page as the view after it.
nonisolated struct KeepsWithNextKey: LayoutValueKey {
    static let defaultValue = false
}

extension View {
    /// Keeps this view on the same page as the next one in a `PageBreakingStack`.
    func keepsWithNext() -> some View {
        layoutValue(key: KeepsWithNextKey.self, value: true)
    }
}
