//
//  WindowTintModifier.swift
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

import SwiftUI

#if targetEnvironment(macCatalyst)
import UIKit

/// Tints the Mac window that shows this view. Toolbar buttons in the title bar take the
/// window's tint, not SwiftUI's `tint`, so without this they stay in the app's accent colour.
private struct WindowTintModifier: ViewModifier {
    let color: Color

    @State private var windowScene: UIWindowScene?

    func body(content: Content) -> some View {
        content
            .background {
                WindowSceneReader { scene in
                    if scene !== windowScene {
                        windowScene = scene
                    }
                }
                .allowsHitTesting(false)
                .accessibilityHidden(true)
            }
            .onChange(of: windowScene, initial: true) { _, scene in
                apply(to: scene)
            }
            .onChange(of: color) {
                apply(to: windowScene)
            }
    }

    private func apply(to scene: UIWindowScene?) {
        for window in scene?.windows ?? [] {
            window.tintColor = UIColor(color)
        }
    }
}
#endif

extension View {
    /// Gives the Mac window's title bar the same tint as the content; nothing on iPhone and iPad.
    func macWindowTint(_ color: Color) -> some View {
        #if targetEnvironment(macCatalyst)
        modifier(WindowTintModifier(color: color))
        #else
        self
        #endif
    }
}
