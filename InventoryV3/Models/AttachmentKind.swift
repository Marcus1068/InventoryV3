//
//  AttachmentKind.swift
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

/// What an attachment holds. Stored by raw value, so the cases must not be renamed.
nonisolated enum AttachmentKind: String, CaseIterable, Sendable {
    case photo
    case document

    /// The name shown when an attachment has no title.
    var title: LocalizedStringResource {
        switch self {
        case .photo: "Photo"
        case .document: "Document"
        }
    }

    var symbolName: String {
        switch self {
        case .photo: "photo"
        case .document: "doc.fill"
        }
    }

    /// The file extension used when the attachment is opened or backed up.
    var fileExtension: String {
        switch self {
        case .photo: "jpg"
        case .document: "pdf"
        }
    }
}
