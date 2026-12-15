//
//  InventoryItem+Duplicate.swift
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

import Foundation
import SwiftData

extension InventoryItem {
    /// Inserts a copy of this item into `context` and returns it.
    ///
    /// The copy keeps every field and relationship, except that its name gets a "Copy" suffix,
    /// its serial number is cleared (serial numbers identify a single physical item) and
    /// it is dated today. The copy starts out owned and at home, whatever the original's status.
    @discardableResult
    func duplicate(in context: ModelContext) -> InventoryItem {
        let copy = InventoryItem()
        context.insert(copy)
        copy.name = String(localized: "\(name) Copy")
        copy.price = price
        copy.quantity = quantity
        copy.remark = remark
        copy.warrantyMonths = warrantyMonths
        copy.purchaseDate = purchaseDate
        copy.imageData = imageData
        copy.pdfData = pdfData
        copy.attachments = sortedAttachments.map { original in
            let attachment = ItemAttachment()
            attachment.kind = original.kind
            attachment.title = original.title
            attachment.data = original.data
            attachment.dateAdded = original.dateAdded
            attachment.sortIndex = original.sortIndex
            context.insert(attachment)
            return attachment
        }
        copy.room = room
        copy.brand = brand
        copy.category = category
        copy.owner = owner
        return copy
    }
}
