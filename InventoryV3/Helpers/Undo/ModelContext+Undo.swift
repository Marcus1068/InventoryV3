//
//  ModelContext+Undo.swift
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

import Foundation
import SwiftData

extension ModelContext {
    /// Names the change just made, as Edit > Undo shows it ("Undo Delete Lamp").
    func nameUndoAction(_ name: LocalizedStringResource) {
        guard let undoManager else { return }
        processPendingChanges()
        undoManager.setActionName(String(localized: name))
    }

    /// Deletes `model`, names the change for Edit > Undo and shows the window's undo note.
    func deleteUndoably(_ model: some PersistentModel, named name: String, notice: UndoNotice?) {
        delete(model)
        nameUndoAction("Delete “\(name)”")
        if undoManager != nil {
            notice?.show("“\(name)” deleted")
        }
    }

    /// Forgets what can be undone, after changes too large to take back one by one, such as
    /// deleting all data, a restore or an import.
    func discardUndoHistory() {
        processPendingChanges()
        undoManager?.removeAllActions()
    }
}
