//
//  InventoryLayoutPicker.swift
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

/// Switches the inventory between photo cards and a table.
struct InventoryLayoutPicker: View {
    @Binding var layoutMode: InventoryLayoutMode

    var body: some View {
        Picker("View", selection: $layoutMode) {
            Label("Grid", systemImage: "square.grid.2x2")
                .tag(InventoryLayoutMode.grid)
            Label("List", systemImage: "list.bullet")
                .tag(InventoryLayoutMode.list)
        }
        .pickerStyle(.segmented)
        .labelStyle(.iconOnly)
        // Two icons need no more room; a toolbar would otherwise stretch the control.
        .fixedSize()
    }
}
