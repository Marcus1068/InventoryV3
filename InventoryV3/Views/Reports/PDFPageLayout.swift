//
//  PDFPageLayout.swift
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

import CoreGraphics
import Foundation

/// Geometry of a paginated PDF report: a header band at the top, a footer band at the bottom
/// and the content band in between, with a gap on either side of the content.
/// The report body is rendered as one tall image and shown on each page shifted up by one content band.
struct PDFPageLayout {
    /// A4 in PostScript points.
    nonisolated static let a4Size = CGSize(width: 595, height: 842)
    /// US Letter in PostScript points.
    nonisolated static let letterSize = CGSize(width: 612, height: 792)

    /// Regions that print on US Letter; everywhere else uses A4.
    nonisolated static let letterRegions: Set<String> = [
        "US", "CA", "MX", "PR", "PH", "CL", "CO", "VE", "CR", "GT", "SV", "PA", "DO"
    ]

    /// The paper size used in `region`: US Letter in North America and a few other countries, A4 elsewhere.
    nonisolated static func pageSize(for region: Locale.Region?) -> CGSize {
        guard let identifier = region?.identifier, letterRegions.contains(identifier) else { return a4Size }
        return letterSize
    }

    /// The paper size for the region the device is set to.
    nonisolated static var currentPageSize: CGSize { pageSize(for: Locale.current.region) }

    let pageSize: CGSize
    let headerHeight: CGFloat
    let footerHeight: CGFloat
    var gap: CGFloat = 10

    var pageRect: CGRect { CGRect(origin: .zero, size: pageSize) }

    var headerRect: CGRect { CGRect(x: 0, y: 0, width: pageSize.width, height: headerHeight) }

    var footerRect: CGRect {
        CGRect(x: 0, y: pageSize.height - footerHeight, width: pageSize.width, height: footerHeight)
    }

    /// The band the body is drawn into, clipped. Its height is never negative.
    var contentRect: CGRect {
        let top = headerHeight + gap
        let height = max(0, pageSize.height - top - gap - footerHeight)
        return CGRect(x: 0, y: top, width: pageSize.width, height: height)
    }

    /// The number of pages needed for a body of the given height; at least one.
    func pageCount(forBodyHeight bodyHeight: CGFloat) -> Int {
        let bandHeight = contentRect.height
        guard bandHeight > 0, bodyHeight > 0 else { return 1 }
        return max(1, Int((bodyHeight / bandHeight).rounded(.up)))
    }

    /// Where to draw the body image on page `pageIndex` (zero-based) so that the right slice
    /// appears in the content band.
    func bodyOrigin(onPage pageIndex: Int) -> CGPoint {
        CGPoint(x: 0, y: contentRect.minY - CGFloat(pageIndex) * contentRect.height)
    }
}
