//
//  ManageDestination.swift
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

/// The lists in the Manage section, shown in the Manage sidebar on iPhone and in the app
/// sidebar on iPad and Mac.
enum ManageDestination: String, Hashable, Codable, CaseIterable, Identifiable {
    case rooms, brands, categories, owners

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .rooms: "Rooms"
        case .brands: "Brands"
        case .categories: "Categories"
        case .owners: "Owners"
        }
    }

    /// The menu item that adds one, e.g. "New Room".
    var newTitle: LocalizedStringResource {
        switch self {
        case .rooms: "New Room"
        case .brands: "New Brand"
        case .categories: "New Category"
        case .owners: "New Owner"
        }
    }

    var symbolName: String {
        switch self {
        case .rooms: "house"
        case .brands: "tag"
        case .categories: "square.grid.2x2"
        case .owners: "person"
        }
    }
}
