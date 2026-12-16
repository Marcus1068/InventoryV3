//
//  TabRootView.swift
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

import SwiftData
import SwiftUI

/// The app in compact width (iPhone, narrow iPad windows, a closed iPhone Duo): a tab bar.
struct TabRootView: View {
    var body: some View {
        TabView {
            Tab("Inventory", systemImage: "list.bullet.rectangle") {
                InventoryGridView()
                    .undoNoticeOverlay()
            }
            Tab("Manage", systemImage: "folder") {
                ManageView()
                    .undoNoticeOverlay()
            }
            Tab("Reports", systemImage: "chart.bar") {
                ReportsView()
            }
            Tab("Export", systemImage: "tablecells") {
                ExportImportView()
            }
            Tab("Settings", systemImage: "gear") {
                SettingsView()
            }
        }
    }
}

#Preview {
    TabRootView()
        .themed(by: ThemeManager())
        .modelContainer(.previewWithSampleData)
}
