//
//  WindowFrameModifier.swift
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

#if targetEnvironment(macCatalyst)
import SwiftUI
import UIKit

/// Gives the window that shows this view its minimum size, restores the saved frame for
/// the first window of a launch, and saves the frame whenever the window deactivates
/// (including Cmd+Q).
struct WindowFrameModifier: ViewModifier {
    @State private var windowScene: UIWindowScene?

    func body(content: Content) -> some View {
        content
            .frame(minWidth: WindowManager.minimumSize.width, minHeight: WindowManager.minimumSize.height)
            .background {
                WindowSceneReader { scene in
                    if scene !== windowScene {
                        windowScene = scene
                    }
                }
                .allowsHitTesting(false)
                .accessibilityHidden(true)
            }
            .task(id: windowScene) {
                guard let windowScene else { return }
                // Wait for the system to finish its own initial window placement first.
                try? await Task.sleep(for: .milliseconds(250))
                WindowManager.restoreFrameIfNeeded(in: windowScene)
                // UIScene.willDeactivateNotification fires on both manual deactivation
                // and Cmd+Q quit, unlike scenePhase .inactive, which is skipped on quit.
                for await notification in NotificationCenter.default.notifications(
                    named: UIScene.willDeactivateNotification,
                    object: windowScene
                ) {
                    guard let scene = notification.object as? UIWindowScene else { continue }
                    WindowManager.save(scene)
                }
            }
    }
}

extension View {
    /// Manages the minimum size and frame persistence of the Mac window showing this view.
    func managesMacWindowFrame() -> some View {
        modifier(WindowFrameModifier())
    }
}
#endif
