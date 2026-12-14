//
//  RoomGroupTests.swift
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

import SwiftData
import Testing
@testable import InventoryV3

@Suite("Grouping by room")
struct RoomGroupTests {
    let store: TestModelStore

    init() throws {
        store = try TestModelStore()
    }

    @Test("Rooms are sorted by name, items without a room come last")
    func roomOrder() {
        let office = store.room("office")
        let bathroom = store.room("Bathroom")
        let attic = store.room("Attic 10")
        let atticTwo = store.room("Attic 2")
        let items = [
            store.item("Lamp", room: office),
            store.item("Toaster"),
            store.item("Mirror", room: bathroom),
            store.item("Box", room: attic),
            store.item("Crate", room: atticTwo)
        ]

        let groups = RoomGroup.grouping(items)

        // Case-insensitive, with numbers compared numerically ("2" before "10")
        #expect(groups.map { $0.room?.name } == ["Attic 2", "Attic 10", "Bathroom", "office", nil])
    }

    @Test("Items within a group are sorted by name")
    func itemOrder() throws {
        let office = store.room("Office")
        let items = [
            store.item("monitor", room: office),
            store.item("Chair", room: office),
            store.item("Desk 10", room: office),
            store.item("Desk 2", room: office)
        ]

        let group = try #require(RoomGroup.grouping(items).first)

        #expect(group.items.map(\.name) == ["Chair", "Desk 2", "Desk 10", "monitor"])
    }

    @Test("Every item appears in exactly one group")
    func groupsPartitionItems() {
        let office = store.room("Office")
        let kitchen = store.room("Kitchen")
        let items = (0..<9).map { index in
            store.item("Item \(index)", room: [office, kitchen, nil][index % 3])
        }

        let groups = RoomGroup.grouping(items)

        #expect(groups.count == 3)
        #expect(groups.allSatisfy { $0.items.count == 3 })
        #expect(Set(groups.flatMap(\.items).map(\.persistentModelID)) == Set(items.map(\.persistentModelID)))
    }

    @Test("Group identifiers are unique, even for rooms with the same name")
    func uniqueIdentifiers() {
        let first = store.room("Office")
        let second = store.room("Office")
        let groups = RoomGroup.grouping([
            store.item("A", room: first),
            store.item("B", room: second),
            store.item("C")
        ])

        #expect(Set(groups.map(\.id)).count == 3)
    }

    @Test("No items, no groups")
    func empty() {
        #expect(RoomGroup.grouping([]).isEmpty)
    }
}
