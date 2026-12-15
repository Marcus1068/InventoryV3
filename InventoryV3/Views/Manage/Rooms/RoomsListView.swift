//
//  RoomsListView.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 09.03.26.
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

/// Rooms in Manage, as cards with their items. See `ManagedCollectionList`.
struct RoomsListView: View {
    @Query(sort: \Room.name) private var rooms: [Room]

    var body: some View {
        ManagedCollectionList(
            models: rooms,
            destination: .rooms,
            title: "Rooms",
            addTitle: "Add Room",
            emptyTitle: "No Rooms",
            emptySymbol: "house",
            emptyDescription: "Tap + to add a room."
        ) { room in
            AddEditRoomView(room: room)
        }
    }
}

#Preview {
    NavigationStack {
        RoomsListView()
    }
    .modelContainer(.previewWithSampleData)
}
