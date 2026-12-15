//
//  SidebarWidthKeeper.swift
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

import UIKit

/// Holds the sidebar of a split view at the saved width and saves the widths the user drags it to.
///
/// SwiftUI sets the split view's `preferredPrimaryColumnWidth` back to `automaticDimension`
/// whenever it updates the split view, which puts the sidebar back at the system's width.
/// The keeper tells that apart from the user dragging the divider, which leaves the
/// preferred width alone, and puts the saved width back.
final class SidebarWidthKeeper {
    private weak var splitViewController: UISplitViewController?
    /// The width the sidebar should have: the saved one, or the last one the user dragged to.
    private var desiredWidth: CGFloat?
    private var saveTask: Task<Void, Never>?

    /// Takes over the sidebar of `splitViewController` and gives it the saved width.
    func attach(to splitViewController: UISplitViewController?) {
        guard let splitViewController, splitViewController !== self.splitViewController else { return }
        self.splitViewController = splitViewController
        splitViewController.minimumPrimaryColumnWidth = SidebarWidth.minimum
        splitViewController.maximumPrimaryColumnWidth = SidebarWidth.maximum
        desiredWidth = SidebarWidth.stored()
        if let desiredWidth {
            splitViewController.preferredPrimaryColumnWidth = desiredWidth
        }
    }

    /// Call with every new width of the sidebar's content.
    func widthChanged(to width: CGFloat) {
        saveTask?.cancel()
        if let splitViewController, let desiredWidth,
           splitViewController.preferredPrimaryColumnWidth == UISplitViewController.automaticDimension {
            // SwiftUI reset the column; this width is not the user's.
            splitViewController.preferredPrimaryColumnWidth = desiredWidth
            return
        }
        saveTask = Task {
            // Saved once the width has stopped changing, not for every step of a drag.
            guard (try? await Task.sleep(for: .milliseconds(500))) != nil,
                  width >= SidebarWidth.minimum else { return }
            let newWidth = SidebarWidth.clamped(width)
            desiredWidth = newWidth
            splitViewController?.preferredPrimaryColumnWidth = newWidth
            SidebarWidth.save(newWidth)
        }
    }
}
