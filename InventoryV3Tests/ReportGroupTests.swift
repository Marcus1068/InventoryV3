//
//  ReportGroupTests.swift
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
import SwiftData
import Testing
@testable import InventoryV3

@Suite("Report groups and options")
struct ReportGroupTests {
    let store: TestModelStore

    init() throws {
        store = try TestModelStore()
    }

    @Test("Groups are sorted by title, items without one come last, items by name")
    func grouping() throws {
        let office = store.room("Office")
        let attic = store.room("Attic")
        store.item("Lamp", room: office)
        store.item("Desk", room: office)
        store.item("Box", room: attic)
        store.item("Loose")

        let groups = ReportGroup.grouping(try store.items(), by: .room)
        #expect(groups.map(\.title) == ["Attic", "Office", String(localized: "No Room")])
        #expect(groups[1].items.map(\.name) == ["Desk", "Lamp"])
        #expect(groups[2].id == nil)
    }

    @Test("Grouping by owner uses the owner's name and total")
    func byOwner() throws {
        let anna = store.owner("Anna")
        store.item("TV", price: 500, owner: anna)
        store.item("Radio", price: 50, owner: anna)
        let groups = ReportGroup.grouping(try store.items(), by: .owner)
        #expect(groups.count == 1)
        #expect(groups[0].title == "Anna")
        #expect(groups[0].totalPrice == 550)
    }

    @Test("Without filters every item is included")
    func noFilter() throws {
        store.item("A", room: store.room("Office"))
        store.item("B")
        let options = InventoryReportOptions()
        #expect(!options.isFiltered)
        #expect(options.items(from: try store.items()).count == 2)
    }

    @Test("Filters by room and owner combine, and leave out items without one")
    func filters() throws {
        let office = store.room("Office")
        let kitchen = store.room("Kitchen")
        let anna = store.owner("Anna")
        store.item("Desk", room: office, owner: anna)
        store.item("Chair", room: office)
        store.item("Kettle", room: kitchen, owner: anna)
        store.item("Loose", owner: anna)

        var options = InventoryReportOptions()
        options.roomIDs = [office.persistentModelID]
        #expect(options.items(from: try store.items()).map(\.name) == ["Chair", "Desk"])
        options.ownerIDs = [anna.persistentModelID]
        #expect(options.isFiltered)
        #expect(options.items(from: try store.items()).map(\.name) == ["Desk"])
    }
}
