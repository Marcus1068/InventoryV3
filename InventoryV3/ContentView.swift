//
//  ContentView.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 09.03.26.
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
import SwiftData

/// The root of every main window: a sidebar in regular width, a tab bar in compact width.
/// An iPhone Duo or a resized window switches between the two while the app runs.
struct ContentView: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @State private var commands = WindowCommandCenter()

    var body: some View {
        Group {
            if horizontalSizeClass == .compact {
                TabRootView()
            } else {
                SidebarRootView()
            }
        }
        .environment(commands)
        .focusedSceneValue(\.windowCommands, commands)
    }
}

#Preview {
    ContentView()
        .themed(by: ThemeManager())
        .modelContainer(
            for: [InventoryItem.self, Room.self, Brand.self, ItemCategory.self, Owner.self],
            inMemory: true
        )
}
