//
//  InventoryOverviewWidget.swift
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

import SwiftUI
import WidgetKit

/// The value of the inventory, warranties that end soon and what is lent.
struct InventoryOverviewWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: WidgetSnapshotStore.widgetKind, provider: InventoryOverviewProvider()) { entry in
            InventoryOverviewView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Inventory Overview")
        .description("Shows the value of your inventory, warranties that end soon and what you lent.")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge, .accessoryRectangular, .accessoryInline])
    }
}

#Preview(as: .systemSmall) {
    InventoryOverviewWidget()
} timeline: {
    InventoryOverviewEntry(date: .now, snapshot: .preview, hasData: true)
}

#Preview(as: .systemMedium) {
    InventoryOverviewWidget()
} timeline: {
    InventoryOverviewEntry(date: .now, snapshot: .preview, hasData: true)
}

#Preview(as: .systemLarge) {
    InventoryOverviewWidget()
} timeline: {
    InventoryOverviewEntry(date: .now, snapshot: .preview, hasData: true)
    InventoryOverviewEntry(date: .now, snapshot: .empty, hasData: false)
}
