//
//  SidebarWidth.swift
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

import CoreGraphics
import Foundation

/// The width of the sidebar on iPad and Mac, kept across launches.
///
/// The user can drag the sidebar wider or narrower. The width is saved once the dragging
/// stops and becomes the sidebar's starting width on the next launch. Until a width was
/// saved, the sidebar starts at the system's own width.
nonisolated enum SidebarWidth {
    /// Narrowest sidebar the user can drag to.
    static let minimum: CGFloat = 200
    /// Widest sidebar the user can drag to.
    static let maximum: CGFloat = 480

    static let storageKey = "sidebarWidth"

    /// The saved width, kept within the allowed range, or `nil` when none was saved.
    static func stored(in defaults: UserDefaults = .standard) -> CGFloat? {
        guard defaults.object(forKey: storageKey) != nil else { return nil }
        return clamped(CGFloat(defaults.double(forKey: storageKey)))
    }

    /// Saves `width` when it is a real sidebar width.
    ///
    /// A width below the minimum comes from a collapsed or still appearing sidebar and is
    /// ignored, so hiding the sidebar doesn't lose the width it had.
    static func save(_ width: CGFloat, in defaults: UserDefaults = .standard) {
        guard width >= minimum else { return }
        defaults.set(Double(clamped(width)), forKey: storageKey)
    }

    /// `width` limited to the range the sidebar can be dragged to.
    static func clamped(_ width: CGFloat) -> CGFloat {
        min(max(width, minimum), maximum)
    }
}
