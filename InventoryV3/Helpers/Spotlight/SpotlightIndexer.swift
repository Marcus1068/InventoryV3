//
//  SpotlightIndexer.swift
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

import CoreSpotlight
import Foundation
import SwiftData
import UniformTypeIdentifiers

/// Keeps the inventory in Spotlight, so items can be found from the system search on Mac,
/// iPhone and iPad. The index stays on the device. It is rebuilt as a whole: the inventory
/// is small, and a full rebuild also drops deleted items and picks up changes from iCloud.
final class SpotlightIndexer {
    static let shared = SpotlightIndexer()

    /// All items share this domain, so a rebuild can drop the old entries first.
    static let domain = "items"

    private var isRunning = false

    /// Indexes the inventory now, then again shortly after each save, for as long as the
    /// calling task runs. Only the first caller of a launch does the work; every window
    /// calls this, but one index is enough.
    func keepIndexed(container: ModelContainer) async {
        guard !isRunning else { return }
        isRunning = true
        defer { isRunning = false }

        await reindex(container: container)
        for await _ in NotificationCenter.default.notifications(named: ModelContext.didSave) {
            // Edits often come in bursts; index once they settle.
            try? await Task.sleep(for: .seconds(2))
            await reindex(container: container)
        }
    }

    /// Replaces the index with the current inventory.
    func reindex(container: ModelContainer) async {
        let items = (try? container.mainContext.fetch(FetchDescriptor<InventoryItem>())) ?? []
        let searchableItems = items.map(Self.searchableItem)
        let index = CSSearchableIndex.default()
        do {
            try await index.deleteSearchableItems(withDomainIdentifiers: [Self.domain])
            try await index.indexSearchableItems(searchableItems)
        } catch {
            // Spotlight is a convenience; the app works the same without it.
        }
    }

    private static func searchableItem(for item: InventoryItem) -> CSSearchableItem {
        let content = SpotlightItemContent(item: item)
        let attributes = CSSearchableItemAttributeSet(contentType: .content)
        attributes.title = content.title
        attributes.contentDescription = content.details
        attributes.keywords = content.keywords
        attributes.thumbnailData = item.imageData
        return CSSearchableItem(
            uniqueIdentifier: content.identifier,
            domainIdentifier: domain,
            attributeSet: attributes
        )
    }
}
