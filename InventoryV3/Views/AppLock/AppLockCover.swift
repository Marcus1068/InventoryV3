//
//  AppLockCover.swift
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

import SwiftUI

/// Covers a window while the app is locked, or while it is in the background so the app
/// switcher shows nothing. Asks to unlock as soon as the window is in front.
struct AppLockCover: ViewModifier {
    let lock: AppLock

    @Environment(\.scenePhase) private var scenePhase

    func body(content: Content) -> some View {
        content
            .accessibilityHidden(lock.isLocked)
            .overlay {
                if lock.isLocked {
                    AppLockScreen(lock: lock)
                } else if lock.isCovered {
                    Rectangle()
                        .fill(.regularMaterial)
                        .ignoresSafeArea()
                }
            }
            .task(id: lock.isLocked) {
                if lock.isLocked && scenePhase == .active {
                    await lock.unlock()
                }
            }
    }
}

extension View {
    /// Hides the content behind the app lock.
    func appLockCover(_ lock: AppLock) -> some View {
        modifier(AppLockCover(lock: lock))
    }
}
