//
//  InventoryFilterMenu.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 14.12.26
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

/// Room and owner filter as a toolbar menu. Replaces the two rows of filter chips at accessibility
/// text sizes, where the chips would take up most of the screen.
struct InventoryFilterMenu: View {
    let rooms: [Room]
    let owners: [Owner]
    @Binding var filter: InventoryFilter
    /// Whether the owned, lent out and gone choice is offered.
    var showsScopes = false

    private var isFiltering: Bool { filter.room != nil || filter.owner != nil || filter.scope != .inStock }

    var body: some View {
        Menu {
            if showsScopes {
                Picker("Show", selection: $filter.scope) {
                    ForEach(InventoryScope.allCases) { scope in
                        Text(scope.title).tag(scope)
                    }
                }
                .pickerStyle(.menu)
            }
            if !rooms.isEmpty {
                Picker("Room", selection: $filter.room) {
                    Text("All Rooms").tag(Room?.none)
                    ForEach(rooms) { room in
                        Text(room.name).tag(Optional(room))
                    }
                }
                .pickerStyle(.menu)
            }
            if !owners.isEmpty {
                Picker("Owner", selection: $filter.owner) {
                    Text("All Owners").tag(Owner?.none)
                    ForEach(owners) { owner in
                        Text(owner.name).tag(Optional(owner))
                    }
                }
                .pickerStyle(.menu)
            }
        } label: {
            Label(
                "Filter",
                systemImage: isFiltering
                    ? "line.3.horizontal.decrease.circle.fill"
                    : "line.3.horizontal.decrease.circle"
            )
        }
    }
}
