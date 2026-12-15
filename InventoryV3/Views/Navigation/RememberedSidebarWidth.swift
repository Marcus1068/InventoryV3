//
//  RememberedSidebarWidth.swift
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

/// Starts the sidebar at its saved width and saves the width whenever the user changes it.
///
/// Apply it to the sidebar column's content inside a `NavigationSplitView`. The work is done
/// by a `SidebarWidthKeeper` on the split view controller behind it, because SwiftUI
/// ignores `navigationSplitViewColumnWidth` in Mac Catalyst and keeps resetting the column.
struct RememberedSidebarWidth: ViewModifier {
    /// A reference, not state that changes: a SwiftUI update would reset the column again.
    @State private var keeper = SidebarWidthKeeper()

    func body(content: Content) -> some View {
        content
            .background {
                SplitViewControllerReader { splitViewController in
                    keeper.attach(to: splitViewController)
                }
                .allowsHitTesting(false)
                .accessibilityHidden(true)
            }
            .onGeometryChange(for: CGFloat.self) { proxy in
                proxy.size.width
            } action: { newWidth in
                keeper.widthChanged(to: newWidth)
            }
    }
}

extension View {
    /// Keeps the sidebar's width across launches.
    func remembersSidebarWidth() -> some View {
        modifier(RememberedSidebarWidth())
    }
}
