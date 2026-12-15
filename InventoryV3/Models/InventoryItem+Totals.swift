//
//  InventoryItem+Totals.swift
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

extension InventoryItem {
    /// How many pieces the item stands for; at least 1, even if a sync delivered less.
    var pieces: Int { max(quantity, 1) }

    /// The value of all pieces: the price times the quantity.
    var totalValue: Double { price * Double(pieces) }
}

extension Sequence<InventoryItem> {
    /// The sum of the values of all items, each counted with its quantity.
    var totalPrice: Double {
        reduce(0) { $0 + $1.totalValue }
    }

    /// How many pieces the items stand for.
    var totalPieces: Int {
        reduce(0) { $0 + $1.pieces }
    }
}
