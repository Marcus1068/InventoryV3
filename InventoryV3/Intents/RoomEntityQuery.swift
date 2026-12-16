//
//  RoomEntityQuery.swift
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

import AppIntents

/// All rooms; a household has few enough to list them all.
nonisolated struct RoomEntityQuery: EnumerableEntityQuery {
    func entities(for identifiers: [RoomEntity.ID]) async throws -> [RoomEntity] {
        await InventoryIntentData.rooms().filter { identifiers.contains($0.id) }
    }

    func allEntities() async throws -> [RoomEntity] {
        await InventoryIntentData.rooms()
    }

    func suggestedEntities() async throws -> [RoomEntity] {
        await InventoryIntentData.rooms()
    }
}
