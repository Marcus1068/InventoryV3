//
//  ItemCategory.swift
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

import Foundation
import SwiftData

@Model
final class ItemCategory {
    var name: String = ""
    var sfSymbol: String = "square.grid.2x2"
    /// The colour of the symbol, a `SymbolColor` raw value; `nil` picks one from the name. Added in 1.6.
    var symbolColor: String?

    @Relationship(deleteRule: .nullify) var items: [InventoryItem]?

    init() {}
}
