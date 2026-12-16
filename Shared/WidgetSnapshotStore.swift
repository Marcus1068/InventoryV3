//
//  WidgetSnapshotStore.swift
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

/// Where the app leaves the widget's summary: a small file in the shared app group.
nonisolated enum WidgetSnapshotStore {
    static let appGroup = "group.de.marcus-deuss.InventoryV3"
    /// The kind of the inventory widget, to reload its timeline.
    static let widgetKind = "InventoryOverview"

    private static var fileURL: URL? {
        FileManager.default
            .containerURL(forSecurityApplicationGroupIdentifier: appGroup)?
            .appending(path: "widget-snapshot.json")
    }

    static func read() -> WidgetSnapshot? {
        guard let fileURL, let data = try? Data(contentsOf: fileURL) else { return nil }
        return try? JSONDecoder().decode(WidgetSnapshot.self, from: data)
    }

    /// Saves `snapshot`; returns whether it differs from the one saved before.
    @discardableResult
    static func write(_ snapshot: WidgetSnapshot) -> Bool {
        guard let fileURL else { return false }
        if let current = read(), current.isSameContent(as: snapshot) { return false }
        guard let data = try? JSONEncoder().encode(snapshot) else { return false }
        try? data.write(to: fileURL, options: .atomic)
        return true
    }
}

extension WidgetSnapshot {
    /// Equal apart from the time it was made.
    nonisolated func isSameContent(as other: WidgetSnapshot) -> Bool {
        var other = other
        other.updated = updated
        return self == other
    }
}
