//
//  InventoryOverviewProvider.swift
//  InventoryWidget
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
import WidgetKit

/// Reads the summary the app left in the app group. The app reloads the widget when the
/// inventory changes; a new entry each midnight drops warranties that have ended.
struct InventoryOverviewProvider: TimelineProvider {
    func placeholder(in context: Context) -> InventoryOverviewEntry {
        InventoryOverviewEntry(date: .now, snapshot: .preview, hasData: true)
    }

    func getSnapshot(in context: Context, completion: @escaping (InventoryOverviewEntry) -> Void) {
        completion(context.isPreview ? placeholder(in: context) : currentEntry(at: .now))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<InventoryOverviewEntry>) -> Void) {
        let now = Date.now
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: now)
        let entries = (0..<3).map { day in
            currentEntry(at: day == 0 ? now : calendar.date(byAdding: .day, value: day, to: today) ?? now)
        }
        completion(Timeline(entries: entries, policy: .atEnd))
    }

    private func currentEntry(at date: Date) -> InventoryOverviewEntry {
        if let snapshot = WidgetSnapshotStore.read() {
            InventoryOverviewEntry(date: date, snapshot: snapshot, hasData: true)
        } else {
            InventoryOverviewEntry(date: date, snapshot: .empty, hasData: false)
        }
    }
}
