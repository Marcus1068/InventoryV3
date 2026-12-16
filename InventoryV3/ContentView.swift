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

import CoreSpotlight
import SwiftUI
import SwiftData

/// The root of every main window: a sidebar in regular width, a tab bar in compact width.
/// An iPhone Duo or a resized window switches between the two while the app runs.
struct ContentView: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @State private var commands = WindowCommandCenter()
    @Environment(\.openWindow) private var openWindow
    /// The item picked in Spotlight or a reminder, shown in a sheet on iPhone and iPad.
    @State private var spotlightItemID: InventoryItem.ID?
    /// Whether Siri or Shortcuts asked to add an item.
    @State private var showingAddItem = false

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
        .onContinueUserActivity(CSSearchableItemActionType, perform: openSpotlightResult)
        .onAppear(perform: openRemindedItem)
        .onChange(of: ReminderResponder.shared.pendingItemID) { openRemindedItem() }
        .onAppear(perform: handleIntentRequest)
        .onChange(of: IntentRouter.shared.pendingRequest) { handleIntentRequest() }
        .sheet(isPresented: $showingAddItem) {
            AddEditInventoryView(item: nil)
                .presentationSizing(.page)
        }
        .sheet(isPresented: isShowingSpotlightItem) {
            InventoryItemWindow(itemID: spotlightItemID, onDone: { spotlightItemID = nil })
        }
    }

    private var isShowingSpotlightItem: Binding<Bool> {
        Binding(
            get: { spotlightItemID != nil },
            set: { if !$0 { spotlightItemID = nil } }
        )
    }

    /// Opens the item picked in Spotlight: in a window of its own on the Mac, in a sheet
    /// on iPhone and iPad.
    private func openSpotlightResult(_ activity: NSUserActivity) {
        guard let identifier = activity.userInfo?[CSSearchableItemActivityIdentifier] as? String,
              let itemID = SpotlightItemContent.itemID(from: identifier) else { return }
        open(itemID)
    }

    /// Opens the item of the reminder the user tapped, if any.
    private func openRemindedItem() {
        guard let itemID = ReminderResponder.shared.takePendingItemID() else { return }
        open(itemID)
    }

    /// Carries out what Siri or Shortcuts asked for: opening an item or adding one.
    private func handleIntentRequest() {
        switch IntentRouter.shared.takePendingRequest() {
        case .openItem(let itemID): open(itemID)
        case .addItem: showingAddItem = true
        case nil: break
        }
    }

    /// Opens an item in a window of its own on the Mac, in a sheet on iPhone and iPad.
    private func open(_ itemID: InventoryItem.ID) {
        #if targetEnvironment(macCatalyst)
        openWindow(value: itemID)
        #else
        spotlightItemID = itemID
        #endif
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
