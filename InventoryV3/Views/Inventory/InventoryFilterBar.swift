//
//  InventoryFilterBar.swift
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

import SwiftUI

/// The rows of room and owner chips above the inventory.
struct InventoryFilterBar: View {
    let rooms: [Room]
    let owners: [Owner]
    @Binding var selectedRoom: Room?
    @Binding var selectedOwner: Owner?
    /// Whether the owned, lent out and gone chips are shown: only once an item is lent or gone.
    var showsScopes = false
    @Binding var scope: InventoryScope

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            if !rooms.isEmpty {
                ScrollView(.horizontal) {
                    HStack {
                        InventoryFilterChip("All Rooms", isSelected: selectedRoom == nil) {
                            selectedRoom = nil
                        }
                        ForEach(rooms) { room in
                            InventoryFilterChip(verbatim: room.name, isSelected: selectedRoom == room) {
                                selectedRoom = selectedRoom == room ? nil : room
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 6)
                }
                .scrollIndicators(.hidden)
            }

            if !owners.isEmpty {
                ScrollView(.horizontal) {
                    HStack {
                        InventoryFilterChip("All Owners", isSelected: selectedOwner == nil) {
                            selectedOwner = nil
                        }
                        ForEach(owners) { owner in
                            InventoryFilterChip(verbatim: owner.name, isSelected: selectedOwner == owner) {
                                selectedOwner = selectedOwner == owner ? nil : owner
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 6)
                }
                .scrollIndicators(.hidden)
            }

            if showsScopes {
                ScrollView(.horizontal) {
                    HStack {
                        ForEach(InventoryScope.allCases) { candidate in
                            InventoryFilterChip(
                                verbatim: String(localized: candidate.title),
                                isSelected: scope == candidate
                            ) {
                                scope = candidate
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 6)
                }
                .scrollIndicators(.hidden)
            }

            Divider()
        }
        // Horizontal scroll views extend into the safe area along their axis. With an asymmetric
        // safe area (an iPhone Duo or a rotated iPhone, where the status bar or camera sits at the
        // side) the chips would run under it. Clip them to the bar, which respects the safe area.
        .clipped()
    }
}
