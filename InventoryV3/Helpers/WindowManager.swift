//
//  WindowManager.swift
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

#if targetEnvironment(macCatalyst)
import UIKit

/// Manages the size and frame persistence of Mac Catalyst windows.
///
/// Windows get their first size from `requestSize(_:for:)` rather than the scene's
/// `defaultSize`: in Mac Catalyst, SwiftUI also makes the default size the window's
/// maximum size, so a window with a default size can't be made larger.
///
/// Every method takes the window scene to act on, so it works with several windows.
/// `WindowFrameModifier` calls these for the window that shows its view.
enum WindowManager {

    // MARK: - Constants

    /// Smallest size of the main window's content; applied as its minimum frame.
    static let minimumSize = CGSize(width: 900, height: 600)

    /// Size of the main window when there is no saved frame yet.
    static let defaultMainSize = CGSize(width: 1280, height: 800)

    private static let frameKey = "com.inventoryv3.windowFrame"

    // MARK: - State

    /// The saved frame is applied to the first window of a launch only. Further windows
    /// get the system's cascaded position, like other Mac apps.
    private static var hasRestoredFrame = false

    // MARK: - Public

    /// Applies the previously saved system frame to `scene`, once per launch, or the default
    /// main window size when nothing was saved yet.
    /// Must be called *after* the system has completed its own initial placement.
    static func restoreFrameIfNeeded(in scene: UIWindowScene) {
        guard !hasRestoredFrame else { return }
        hasRestoredFrame = true
        guard let frame = savedFrame else {
            requestSize(defaultMainSize, for: scene)
            return
        }
        scene.requestGeometryUpdate(
            UIWindowScene.GeometryPreferences.Mac(systemFrame: frame)
        ) { _ in }
    }

    /// Asks the system to give `scene` the given size, keeping its position.
    static func requestSize(_ size: CGSize, for scene: UIWindowScene) {
        let origin = scene.effectiveGeometry.systemFrame.origin
        scene.requestGeometryUpdate(
            UIWindowScene.GeometryPreferences.Mac(systemFrame: CGRect(origin: origin, size: size))
        ) { _ in }
    }

    /// Persists the system frame of `scene` to `UserDefaults`, so the next launch opens
    /// where the most recently used window was. Guards against saving a zero/stub frame
    /// that appears before the window has fully laid out.
    static func save(_ scene: UIWindowScene) {
        let frame = scene.effectiveGeometry.systemFrame
        guard frame.size.width > 100, frame.size.height > 100 else { return }
        UserDefaults.standard.set(
            [frame.origin.x, frame.origin.y, frame.size.width, frame.size.height],
            forKey: frameKey
        )
    }

    // MARK: - Private

    private static var savedFrame: CGRect? {
        guard let vals = UserDefaults.standard.array(forKey: frameKey) as? [Double],
              vals.count == 4,
              vals[2] > 100, vals[3] > 100 else { return nil }
        return CGRect(x: vals[0], y: vals[1], width: vals[2], height: vals[3])
    }
}
#endif
