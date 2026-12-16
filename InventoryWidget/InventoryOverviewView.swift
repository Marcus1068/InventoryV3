//
//  InventoryOverviewView.swift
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

/// Picks the layout for the widget's size.
struct InventoryOverviewView: View {
    let entry: InventoryOverviewEntry
    @Environment(\.widgetFamily) private var family

    var body: some View {
        switch family {
        case .accessoryInline:
            Text(entry.snapshot.totalValue, format: entry.snapshot.totalValueFormat)
        case .accessoryRectangular:
            AccessoryOverviewView(entry: entry)
        case .systemMedium:
            MediumOverviewView(entry: entry)
        case .systemLarge, .systemExtraLarge:
            LargeOverviewView(entry: entry)
        default:
            TotalValueView(entry: entry)
        }
    }
}
