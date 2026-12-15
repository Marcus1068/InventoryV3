//
//  MacInitialWindowSize.swift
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

/// Gives the Mac window that shows this view its first size once, when it opens.
///
/// Used instead of the scene's `defaultSize`, which in Mac Catalyst also becomes the
/// window's maximum size. Afterwards the user can resize the window freely.
struct MacInitialWindowSize: ViewModifier {
    let size: CGSize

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
            .task(id: windowScene) {
                guard let windowScene else { return }
                // Wait for the system to finish its own initial window placement first.
                try? await Task.sleep(for: .milliseconds(250))
                WindowManager.requestSize(size, for: windowScene)
            }
    }
}

extension View {
    /// Gives the Mac window showing this view the given size when it opens.
    func macInitialWindowSize(width: CGFloat, height: CGFloat) -> some View {
        modifier(MacInitialWindowSize(size: CGSize(width: width, height: height)))
    }
}
#endif
