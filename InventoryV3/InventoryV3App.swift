//
//  InventoryV3App.swift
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
import UserNotifications

@main
struct InventoryV3App: App {
    @State private var showSplash = true
    @State private var themeManager = ThemeManager()
    @State private var appLock = AppLock()
    @Environment(\.scenePhase) private var scenePhase

    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            InventoryItem.self,
            Room.self,
            Brand.self,
            ItemCategory.self,
            Owner.self,
            ItemAttachment.self
        ])
        let configuration = ModelConfiguration(
            schema: schema,
            cloudKitDatabase: .automatic
        )
        do {
            return try ModelContainer(for: schema, configurations: [configuration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    init() {
        // Opens the item of a tapped reminder; set before the app finishes launching.
        UNUserNotificationCenter.current().delegate = ReminderResponder.shared
    }

    var body: some Scene {
        WindowGroup(id: AppWindow.main) {
            ZStack {
                ContentView()
                #if !targetEnvironment(macCatalyst)
                if showSplash {
                    SplashScreenView {
                        withAnimation(.easeInOut(duration: 0.55)) {
                            showSplash = false
                        }
                    }
                    .transition(.opacity)
                    .zIndex(1)
                }
                #endif
            }
            .themed(by: themeManager)
            .appLockCover(appLock)
            .environment(appLock)
            #if targetEnvironment(macCatalyst)
            .managesMacWindowFrame()
            #endif
            .task {
                await SpotlightIndexer.shared.keepIndexed(container: sharedModelContainer)
            }
            .task {
                await ReminderScheduler.shared.keepScheduled(container: sharedModelContainer)
            }
        }
        #if targetEnvironment(macCatalyst)
        // No defaultSize here: in Mac Catalyst it also caps the window size.
        // WindowManager gives the window its first size instead.
        .windowResizability(.contentMinSize)
        #endif
        .modelContainer(sharedModelContainer)
        .commands {
            InventoryCommands()
        }
        .onChange(of: scenePhase) { _, phase in
            switch phase {
            case .background: appLock.didEnterBackground()
            case .active: appLock.didBecomeActive()
            default: break
            }
        }

        #if targetEnvironment(macCatalyst)
        // Settings and About in windows of their own, as Mac apps have them.
        WindowGroup(for: AuxiliaryWindow.self) { $window in
            AuxiliaryWindowView(window: window)
                .themed(by: themeManager)
                .appLockCover(appLock)
                .environment(appLock)
                .macInitialWindowSize(width: 560, height: 720)
        }
        .windowResizability(.contentMinSize)
        .modelContainer(sharedModelContainer)
        #endif

        // One item in a window of its own, opened from the inventory table.
        WindowGroup("Item", for: InventoryItem.ID.self) { $itemID in
            InventoryItemWindow(itemID: itemID)
                .themed(by: themeManager)
                .appLockCover(appLock)
                .environment(appLock)
                #if targetEnvironment(macCatalyst)
                .macInitialWindowSize(width: 520, height: 720)
                #endif
        }
        #if targetEnvironment(macCatalyst)
        .windowResizability(.contentMinSize)
        #endif
        .modelContainer(sharedModelContainer)
    }
}
