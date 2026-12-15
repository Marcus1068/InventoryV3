//
//  DamageClaimTests.swift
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

import Foundation
import Testing
@testable import InventoryV3

@Suite("Damage claim")
struct DamageClaimTests {
    let store: TestModelStore

    init() throws {
        store = try TestModelStore()
    }

    @Test("Only the chosen items are in the claim, sorted by name")
    func chosenItems() throws {
        let television = store.item("TV", price: 900)
        let laptop = store.item("Laptop", price: 1500)
        store.item("Chair")

        var claim = DamageClaim()
        claim.toggle(television)
        claim.toggle(laptop)
        #expect(claim.items(from: try store.items()).map(\.name) == ["Laptop", "TV"])

        claim.toggle(television)
        #expect(claim.items(from: try store.items()).map(\.name) == ["Laptop"])
    }

    @Test("Search matches the name, room and serial number, ignoring case")
    func search() {
        let item = store.item("Sony Bravia", room: store.room("Living Room"))
        item.serialNumber = "SN-42"
        #expect(DamageClaim.item(item, matches: ""))
        #expect(DamageClaim.item(item, matches: "bravia"))
        #expect(DamageClaim.item(item, matches: "living"))
        #expect(DamageClaim.item(item, matches: "sn-42"))
        #expect(!DamageClaim.item(item, matches: "Kitchen"))
    }
}
