//
//  ItemPrintJob.swift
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

import Foundation

/// Something that can be printed for one item.
enum ItemPrintJob: Hashable, Identifiable {
    /// One page with the item's photo and every detail.
    case dataSheet
    /// The data sheet followed by the pages of the stored receipt.
    case dataSheetWithReceipt
    /// The stored receipt or document on its own.
    case receipt
    /// The item's photo, fitted to the page.
    case photo

    var id: Self { self }

    /// The menu title; the ellipsis says that the print dialog follows.
    var menuTitle: LocalizedStringResource {
        switch self {
        case .dataSheet: "Data Sheet…"
        case .dataSheetWithReceipt: "Data Sheet with Receipt…"
        case .receipt: "Receipt…"
        case .photo: "Photo…"
        }
    }

    var symbolName: String {
        switch self {
        case .dataSheet: "doc.text"
        case .dataSheetWithReceipt: "doc.on.doc"
        case .receipt: "doc.richtext"
        case .photo: "photo"
        }
    }

    /// The jobs for an item, in menu order: the receipt and photo jobs only when there is one.
    static func available(hasReceipt: Bool, hasPhoto: Bool) -> [ItemPrintJob] {
        var jobs: [ItemPrintJob] = [.dataSheet]
        if hasReceipt {
            jobs += [.dataSheetWithReceipt, .receipt]
        }
        if hasPhoto {
            jobs.append(.photo)
        }
        return jobs
    }

    /// The jobs for `item`, in menu order.
    static func available(for item: InventoryItem) -> [ItemPrintJob] {
        available(hasReceipt: item.hasReceipt, hasPhoto: item.hasPhoto)
    }
}

extension InventoryItem {
    /// Whether a receipt or other document is stored. Older stores can hold empty data.
    var hasReceipt: Bool { !(pdfData?.isEmpty ?? true) }
    /// Whether a photo is stored.
    var hasPhoto: Bool { !(imageData?.isEmpty ?? true) }
}
