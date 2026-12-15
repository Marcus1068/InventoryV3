//
//  InventoryItemMovingTests.swift
//  InventoryV3Tests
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

import Foundation
import SwiftData
import Testing
@testable import InventoryV3

@Suite("Dragging items onto a room")
struct InventoryItemMovingTests {
    @Test("A drag carries the item ids, and the names for other apps")
    func dragPayload() throws {
        let store = try TestModelStore()
        let lamp = store.item("Lamp")
        let chair = store.item("Chair")
        let transfer = InventoryItemsTransfer([lamp, chair])
        #expect(transfer.itemIDs == [lamp.id, chair.id])
        #expect(transfer.names == ["Lamp", "Chair"])
    }

    @Test("The payload survives encoding, as when dropped")
    func roundTrip() throws {
        let store = try TestModelStore()
        let transfer = InventoryItemsTransfer([store.item("Lamp")])
        let decoded = try JSONDecoder().decode(InventoryItemsTransfer.self, from: JSONEncoder().encode(transfer))
        #expect(decoded == transfer)
    }

    @Test("Dropping items on a room moves only the ones not already there")
    func move() throws {
        let store = try TestModelStore()
        let office = store.room("Office")
        let kitchen = store.room("Kitchen")
        let lamp = store.item("Lamp", room: office)
        let chair = store.item("Chair", room: kitchen)
        let desk = store.item("Desk")
        let moved = InventoryItem.move([lamp.id, chair.id, desk.id], to: office, in: store.context)
        #expect(moved == 2)
        #expect(lamp.room == office)
        #expect(chair.room == office)
        #expect(desk.room == office)
    }

    @Test("Unknown ids are ignored")
    func unknownIDs() throws {
        let store = try TestModelStore()
        let office = store.room("Office")
        #expect(InventoryItem.move([UUID()], to: office, in: store.context) == 0)
    }
}
