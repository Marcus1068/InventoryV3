//
//  StorageUsage.swift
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

/// How much space the photos and documents of the inventory take.
struct StorageUsage: Equatable {
    var photoCount = 0
    var photoBytes = 0
    var documentCount = 0
    var documentBytes = 0

    var totalBytes: Int { photoBytes + documentBytes }

    /// Counts item photos, room photos, owner pictures and further photos as photos, and item
    /// PDFs and further documents as documents.
    init(items: [InventoryItem], rooms: [Room] = [], owners: [Owner] = []) {
        let attachments = items.flatMap(\.sortedAttachments)
        let attached = { (kind: AttachmentKind) in
            attachments.filter { $0.attachmentKind == kind }.compactMap(\.data)
        }
        let photos = items.compactMap(\.imageData) + rooms.compactMap(\.photoData) + owners.compactMap(\.imageData)
            + attached(.photo)
        photoCount = photos.count
        photoBytes = photos.reduce(0) { $0 + $1.count }
        let documents = items.compactMap(\.pdfData) + attached(.document)
        documentCount = documents.count
        documentBytes = documents.reduce(0) { $0 + $1.count }
    }
}
