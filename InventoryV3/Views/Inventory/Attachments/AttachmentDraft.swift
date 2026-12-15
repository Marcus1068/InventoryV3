//
//  AttachmentDraft.swift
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

/// An attachment while the item is being edited; written to the store only on Save, so
/// Cancel leaves everything as it was.
struct AttachmentDraft: Identifiable, Equatable {
    /// The id of the stored attachment it came from, or a new one.
    let id: UUID
    let kind: AttachmentKind
    var title: String
    let data: Data
    let dateAdded: Date

    init(kind: AttachmentKind, title: String = "", data: Data, id: UUID = UUID(), dateAdded: Date = .now) {
        self.id = id
        self.kind = kind
        self.title = title
        self.data = data
        self.dateAdded = dateAdded
    }

    init(attachment: ItemAttachment) {
        self.init(
            kind: attachment.attachmentKind,
            title: attachment.title,
            data: attachment.data ?? Data(),
            id: attachment.id,
            dateAdded: attachment.dateAdded
        )
    }
}
