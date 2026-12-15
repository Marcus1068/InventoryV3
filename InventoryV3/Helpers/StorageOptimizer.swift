//
//  StorageOptimizer.swift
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
import Observation
import SwiftData

/// Shrinks the photos and documents already stored, one after another.
@Observable
final class StorageOptimizer {
    private(set) var isRunning = false
    /// From 0 to 1 while running.
    private(set) var progress = 0.0
    /// The bytes saved by the last run; `nil` before the first run.
    private(set) var savedBytes: Int?

    func optimize(context: ModelContext) async {
        guard !isRunning else { return }
        isRunning = true
        progress = 0
        defer { isRunning = false }

        let items = (try? context.fetch(FetchDescriptor<InventoryItem>())) ?? []
        let rooms = (try? context.fetch(FetchDescriptor<Room>())) ?? []
        let owners = (try? context.fetch(FetchDescriptor<Owner>())) ?? []
        let steps = Double(max(1, items.count + rooms.count + owners.count))
        var done = 0.0
        var saved = 0

        for item in items {
            saved += await shrinkPhoto(item.imageData) { item.imageData = $0 }
            if let data = item.pdfData, let smaller = await MediaCompressor.smallerPDF(data) {
                saved += data.count - smaller.count
                item.pdfData = smaller
            }
            for attachment in item.sortedAttachments {
                saved += await shrink(attachment)
            }
            done += 1
            progress = done / steps
        }
        for room in rooms {
            saved += await shrinkPhoto(room.photoData) { room.photoData = $0 }
            done += 1
            progress = done / steps
        }
        for owner in owners {
            saved += await shrinkPhoto(owner.imageData) { owner.imageData = $0 }
            done += 1
            progress = done / steps
        }
        try? context.save()
        savedBytes = saved
    }

    /// Stores a smaller copy of a further photo or document; returns the bytes saved. Photos
    /// keep a larger size than the main photo, so type plates stay readable.
    private func shrink(_ attachment: ItemAttachment) async -> Int {
        guard let data = attachment.data else { return 0 }
        let smaller = switch attachment.attachmentKind {
        case .photo: await MediaCompressor.smallerPhoto(data, maxDimension: Int(ImageHelper.attachmentDimension))
        case .document: await MediaCompressor.smallerPDF(data)
        }
        guard let smaller else { return 0 }
        attachment.data = smaller
        return data.count - smaller.count
    }

    /// Stores a smaller copy of the photo through `store`; returns the bytes saved.
    private func shrinkPhoto(_ data: Data?, store: (Data) -> Void) async -> Int {
        guard let data, let smaller = await MediaCompressor.smallerPhoto(data) else { return 0 }
        store(smaller)
        return data.count - smaller.count
    }
}
