//
//  ItemAttachment.swift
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

/// A further photo or PDF of an item, besides its main photo and receipt: a type plate, an
/// invoice, a manual. Added in 1.6. Deleted together with its item.
@Model
final class ItemAttachment {
    var id: UUID = UUID()
    /// An `AttachmentKind` raw value; read `attachmentKind`.
    var kind: String = AttachmentKind.photo.rawValue
    /// What the user called it; empty for none.
    var title: String = ""
    // Not `.externalStorage`, like the item's photo: CloudKit stores large values as assets.
    var data: Data?
    var dateAdded: Date = Date.now
    /// The position among the item's attachments.
    var sortIndex: Int = 0

    var item: InventoryItem?

    init() {}

    /// The kind; unknown values, e.g. from a newer version, count as documents.
    var attachmentKind: AttachmentKind {
        AttachmentKind(rawValue: kind) ?? .document
    }
}
