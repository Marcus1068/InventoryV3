//
//  UndoTests.swift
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
import Testing
@testable import InventoryV3

@Suite("Undo")
struct UndoTests {
    let store: TestModelStore

    init() throws {
        store = try TestModelStore()
    }

    @Test("A deleted item comes back with Undo, and the note names it")
    func deleteAndUndo() throws {
        let undoManager = UndoManager()
        store.context.undoManager = undoManager
        let lamp = store.item("Lamp")
        try store.context.save()
        store.context.discardUndoHistory()

        let notice = UndoNotice()
        store.context.deleteUndoably(lamp, named: lamp.name, notice: notice)
        try store.context.save()
        #expect(try store.items().isEmpty)
        #expect(notice.message != nil)
        #expect(undoManager.canUndo)

        undoManager.undo()
        #expect(try store.items().map(\.name) == ["Lamp"])
    }

    @Test("Large changes clear what can be undone")
    func discardHistory() {
        let undoManager = UndoManager()
        store.context.undoManager = undoManager
        store.item("Lamp")
        store.context.processPendingChanges()
        #expect(undoManager.canUndo)
        store.context.discardUndoHistory()
        #expect(!undoManager.canUndo)
    }

    @Test("A note's timer hides only that note, not a newer one")
    func noticeGeneration() {
        let notice = UndoNotice()
        notice.show("First")
        let first = notice.generation
        notice.show("Second")
        notice.dismiss(after: first)
        #expect(notice.message != nil)
        notice.dismiss(after: notice.generation)
        #expect(notice.message == nil)
    }
}
