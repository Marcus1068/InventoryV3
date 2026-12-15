//
//  ItemDisposal.swift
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

/// Why an item left the inventory. Stored by raw value, so the cases must not be renamed.
enum ItemDisposal: String, CaseIterable, Identifiable, Codable {
    case sold
    case disposed
    case givenAway

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .sold: "Sold"
        case .disposed: "Disposed Of"
        case .givenAway: "Given Away"
        }
    }

    var symbolName: String {
        switch self {
        case .sold: "eurosign.circle"
        case .disposed: "trash"
        case .givenAway: "gift"
        }
    }
}
