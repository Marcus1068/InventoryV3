//
//  TestModelStore.swift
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

import Foundation
import SwiftData
@testable import InventoryV3

/// An isolated in-memory SwiftData store for one test.
struct TestModelStore {
    let container: ModelContainer
    var context: ModelContext { container.mainContext }

    init() throws {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        container = try ModelContainer(for: InventoryItem.self, configurations: config)
    }

    func fetchAll<Model: PersistentModel>(_ type: Model.Type) throws -> [Model] {
        try context.fetch(FetchDescriptor<Model>())
    }

    /// All inventory items, sorted by name.
    func items() throws -> [InventoryItem] {
        try context.fetch(FetchDescriptor<InventoryItem>(sortBy: [SortDescriptor(\.name)]))
    }

    // MARK: - Fixtures

    @discardableResult
    func room(_ name: String) -> Room {
        let room = Room()
        room.name = name
        context.insert(room)
        return room
    }

    @discardableResult
    func owner(_ name: String) -> Owner {
        let owner = Owner()
        owner.name = name
        context.insert(owner)
        return owner
    }

    @discardableResult
    func item(_ name: String, price: Double = 0, room: Room? = nil, owner: Owner? = nil) -> InventoryItem {
        let item = InventoryItem()
        item.name = name
        item.price = price
        item.room = room
        item.owner = owner
        context.insert(item)
        return item
    }
}
