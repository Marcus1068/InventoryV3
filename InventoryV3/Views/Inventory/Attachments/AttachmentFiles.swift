//
//  AttachmentFiles.swift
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

/// Writes attachments to temporary files, so Quick Look can show them and page through them.
enum AttachmentFiles {
    /// One file per attachment, in a folder of its own for `itemID`, named after the title.
    static func write(_ attachments: [ItemAttachment], itemID: UUID) -> [URL] {
        let folder = URL.temporaryDirectory.appending(path: "Attachments/\(itemID.uuidString)")
        try? FileManager.default.removeItem(at: folder)
        try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        return attachments.enumerated().compactMap { index, attachment in
            guard let data = attachment.data else { return nil }
            let kind = attachment.attachmentKind
            let url = folder.appending(path: fileName(
                title: attachment.title, kind: kind, position: index + 1
            ))
            return (try? data.write(to: url)) == nil ? nil : url
        }
    }

    /// "2 Type Plate.jpg": the position keeps names unique and in order; characters that
    /// file systems reject become dashes.
    static func fileName(title: String, kind: AttachmentKind, position: Int) -> String {
        let name = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let base = name.isEmpty ? String(localized: kind.title) : name
        let safe = String(base.map { "/\\:?*\"<>|".contains($0) ? "-" : $0 }.prefix(80))
        return "\(position) \(safe).\(kind.fileExtension)"
    }
}
