//
//  SymbolPickerContext.swift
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

/// What a symbol is chosen for; decides which groups the picker shows first.
nonisolated enum SymbolPickerContext: Sendable {
    case room
    case brand
    case category

    /// The groups in the order the picker shows them.
    var groupOrder: [SymbolGroup] {
        switch self {
        case .room:
            [.rooms, .furniture, .kitchen, .electronics, .media, .hobby, .sports, .clothing,
             .tools, .vehicles, .valuables, .health, .animals, .general]
        case .category:
            [.electronics, .kitchen, .furniture, .media, .hobby, .sports, .clothing, .tools,
             .vehicles, .valuables, .health, .animals, .general, .rooms]
        case .brand:
            [.general, .electronics, .kitchen, .furniture, .media, .hobby, .sports, .clothing,
             .tools, .vehicles, .valuables, .health, .animals, .rooms]
        }
    }
}
