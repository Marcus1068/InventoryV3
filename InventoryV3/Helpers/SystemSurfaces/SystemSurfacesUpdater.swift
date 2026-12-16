//
//  SystemSurfacesUpdater.swift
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

import AppIntents
import Foundation
import SwiftData
import WidgetKit

/// Keeps what the system shows outside the app up to date: the widget's summary and the
/// rooms and items Siri offers in its phrases.
final class SystemSurfacesUpdater {
    static let shared = SystemSurfacesUpdater()

    private var isRunning = false

    /// Updates now, then shortly after each save, for as long as the calling task runs.
    /// Every window calls this; only the first caller of a launch does the work.
    func keepUpdated(container: ModelContainer) async {
        guard !isRunning else { return }
        isRunning = true
        defer { isRunning = false }

        update(container: container)
        for await _ in NotificationCenter.default.notifications(named: ModelContext.didSave) {
            // Edits often come in bursts; update once they settle.
            try? await Task.sleep(for: .seconds(2))
            update(container: container)
        }
    }

    func update(container: ModelContainer) {
        let context = container.mainContext
        let items = (try? context.fetch(FetchDescriptor<InventoryItem>())) ?? []
        let roomCount = (try? context.fetchCount(FetchDescriptor<Room>())) ?? 0
        let snapshot = WidgetSnapshot(
            items: items,
            roomCount: roomCount,
            currencyCode: InventoryItemPresentation.currencyCode
        )
        if WidgetSnapshotStore.write(snapshot) {
            WidgetCenter.shared.reloadTimelines(ofKind: WidgetSnapshotStore.widgetKind)
            InventoryShortcuts.updateAppShortcutParameters()
        }
    }
}
