//
//  InventoryItem+Attachments.swift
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

extension InventoryItem {
    /// The attachments that hold data, in the order the user arranged them.
    var sortedAttachments: [ItemAttachment] {
        (attachments ?? [])
            .filter { !($0.data?.isEmpty ?? true) }
            .sorted { ($0.sortIndex, $0.dateAdded) < ($1.sortIndex, $1.dateAdded) }
    }

    /// Whether the item has a receipt or a further document.
    var hasAnyDocument: Bool {
        hasReceipt || sortedAttachments.contains { $0.attachmentKind == .document }
    }
}
