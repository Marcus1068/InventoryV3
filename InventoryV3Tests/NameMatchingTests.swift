//
//  NameMatchingTests.swift
//  InventoryV3Tests
//
//  Created by Marcus Deuß on 14.12.26.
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

import Testing
@testable import InventoryV3

@Suite("Name matching")
struct NameMatchingTests {
    let store: TestModelStore
    let kitchen: Room
    let office: Room

    init() throws {
        store = try TestModelStore()
        kitchen = store.room("Kitchen")
        office = store.room("Office")
    }

    private var rooms: [Room] { [kitchen, office] }

    @Test("The key ignores case and surrounding whitespace", arguments: [
        ("Kitchen", "kitchen"),
        ("  Living Room ", "living room"),
        ("ÄRGER", "ärger"),
        ("   ", "")
    ])
    func key(name: String, expected: String) {
        #expect(NameMatching.key(for: name) == expected)
    }

    @Test("Cleaning removes only surrounding whitespace")
    func cleaned() {
        #expect(NameMatching.cleaned("  Living  Room ") == "Living  Room")
    }

    @Test("A name used by another model is a duplicate, regardless of case and whitespace", arguments: [
        "Kitchen", "kitchen", "KITCHEN", " Kitchen  "
    ])
    func duplicate(name: String) {
        #expect(NameMatching.isDuplicate(name, among: rooms, excluding: nil))
        #expect(!NameMatching.canSave(name, among: rooms, excluding: nil))
    }

    @Test("A new name is not a duplicate")
    func newName() {
        #expect(!NameMatching.isDuplicate("Garage", among: rooms, excluding: nil))
        #expect(NameMatching.canSave("Garage", among: rooms, excluding: nil))
    }

    @Test("The model being edited may keep or re-case its own name")
    func editingOwnName() {
        #expect(!NameMatching.isDuplicate("Kitchen", among: rooms, excluding: kitchen))
        #expect(NameMatching.canSave("kitchen ", among: rooms, excluding: kitchen))
    }

    @Test("Renaming to another model's name is a duplicate")
    func renamingToOtherName() {
        #expect(NameMatching.isDuplicate("office", among: rooms, excluding: kitchen))
    }

    @Test("Empty and whitespace-only names are not duplicates but cannot be saved", arguments: ["", "   "])
    func emptyName(name: String) {
        #expect(!NameMatching.isDuplicate(name, among: rooms, excluding: nil))
        #expect(!NameMatching.canSave(name, among: rooms, excluding: nil))
    }

    @Test("Any name can be saved when nothing exists yet")
    func emptyStore() {
        #expect(NameMatching.canSave("Kitchen", among: [Room](), excluding: nil))
    }
}
