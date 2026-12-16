//
//  UndoSupport.swift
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

import SwiftData
import SwiftUI

/// Lets a window undo changes to its data: Edit > Undo and ⌘Z on the Mac, shaking the iPhone,
/// and the note that `undoNoticeOverlay()` shows after a deletion.
///
/// All windows share the main model context, so it takes the undo manager of the window
/// that was last active.
private struct UndoSupport: ViewModifier {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.undoManager) private var undoManager
    @Environment(\.scenePhase) private var scenePhase
    @State private var notice = UndoNotice()

    func body(content: Content) -> some View {
        content
            .environment(notice)
            .onAppear(perform: attachUndoManager)
            .onChange(of: scenePhase) { _, phase in
                if phase == .active { attachUndoManager() }
            }
            .onChange(of: undoManager.map(ObjectIdentifier.init)) { attachUndoManager() }
    }

    private func attachUndoManager() {
        guard let undoManager, modelContext.undoManager !== undoManager else { return }
        modelContext.undoManager = undoManager
    }
}

extension View {
    /// Makes changes to the data undoable in this window. Apply it to the root of each window.
    func supportsUndo() -> some View {
        modifier(UndoSupport())
    }
}
