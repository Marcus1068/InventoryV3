//
//  SplitViewControllerReader.swift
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
import UIKit

/// Finds the `UISplitViewController` that hosts this view, the one behind a SwiftUI
/// `NavigationSplitView` on iPad and Mac.
///
/// Needed for the sidebar width: the split view ignores the widths set with
/// `navigationSplitViewColumnWidth` when it opens, but takes `preferredPrimaryColumnWidth`.
struct SplitViewControllerReader: UIViewRepresentable {
    let onFind: (UISplitViewController?) -> Void

    func makeUIView(context: Context) -> ReaderView {
        let view = ReaderView()
        view.onFind = onFind
        return view
    }

    func updateUIView(_ uiView: ReaderView, context: Context) {
        uiView.onFind = onFind
    }

    /// An invisible view that looks up its split view controller once it is in a window.
    final class ReaderView: UIView {
        var onFind: ((UISplitViewController?) -> Void)?

        override func didMoveToWindow() {
            super.didMoveToWindow()
            guard window != nil else { return }
            var responder: UIResponder? = self
            while let current = responder, !(current is UISplitViewController) {
                responder = current.next
            }
            onFind?(responder as? UISplitViewController)
        }
    }
}
