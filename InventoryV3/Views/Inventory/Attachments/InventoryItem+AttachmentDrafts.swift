//
//  InventoryItem+AttachmentDrafts.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 16.12.26.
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
    /// Makes the item's attachments match `drafts`: removed ones are deleted, kept ones get
    /// their new title and position, new ones are inserted. The item must be in `context`.
    func applyAttachments(_ drafts: [AttachmentDraft], in context: ModelContext) {
        var existing = Dictionary((attachments ?? []).map { ($0.id, $0) }) { first, _ in first }
        var result: [ItemAttachment] = []
        for (index, draft) in drafts.enumerated() {
            let attachment: ItemAttachment
            if let stored = existing.removeValue(forKey: draft.id) {
                attachment = stored
            } else {
                attachment = ItemAttachment()
                attachment.id = draft.id
                attachment.kind = draft.kind.rawValue
                attachment.data = draft.data
                attachment.dateAdded = draft.dateAdded
                context.insert(attachment)
            }
            attachment.title = draft.title.trimmingCharacters(in: .whitespacesAndNewlines)
            attachment.sortIndex = index
            result.append(attachment)
        }
        for removed in existing.values {
            context.delete(removed)
        }
        attachments = result
    }
}
