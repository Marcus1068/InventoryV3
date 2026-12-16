//
//  UndoNoticeOverlay.swift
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

/// Shows the window's undo note at the bottom of a page, above the tab bar or toolbar.
private struct UndoNoticeOverlay: ViewModifier {
    @Environment(UndoNotice.self) private var notice: UndoNotice?
    @Environment(\.undoManager) private var undoManager
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func body(content: Content) -> some View {
        content
            .overlay(alignment: .bottom) {
                if let notice, let message = notice.message {
                    UndoNoticeBanner(message: message) {
                        undoManager?.undo()
                        notice.dismiss()
                    }
                    .transition(reduceMotion ? .opacity : .move(edge: .bottom).combined(with: .opacity))
                    .task(id: notice.generation) {
                        let generation = notice.generation
                        try? await Task.sleep(for: UndoNotice.duration)
                        withAnimation { notice.dismiss(after: generation) }
                    }
                }
            }
            .animation(.snappy, value: notice?.generation)
            .animation(.snappy, value: notice?.message == nil)
    }
}

extension View {
    /// Shows the undo note of `supportsUndo()` over this page.
    func undoNoticeOverlay() -> some View {
        modifier(UndoNoticeOverlay())
    }
}
