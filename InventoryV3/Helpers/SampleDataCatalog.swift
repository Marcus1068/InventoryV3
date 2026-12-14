//
//  SampleDataCatalog.swift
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

import SwiftUI

/// Static demo data used by `SampleDataGenerator`.
enum SampleDataCatalog {

    /// A named entity with an SF Symbol (rooms, brands, categories).
    typealias Entry = (name: String, symbol: String)

    static let rooms: [Entry] = [
        ("Living Room", "sofa"),
        ("Kitchen", "fork.knife"),
        ("Bedroom", "bed.double"),
        ("Office", "desktopcomputer"),
        ("Garage", "car"),
        ("Bathroom", "shower"),
        ("Dining Room", "fork.knife.circle"),
        ("Children's Room", "gamecontroller"),
        ("Basement", "archivebox")
    ]

    static let brands: [Entry] = [
        ("Apple", "applelogo"),
        ("Samsung", "tv"),
        ("IKEA", "house"),
        ("Sony", "headphones"),
        ("Bosch", "wrench.and.screwdriver"),
        ("LG", "display"),
        ("Dyson", "wind"),
        ("Miele", "washer.fill"),
        ("Philips", "lightbulb.fill"),
        ("DeWalt", "hammer.fill"),
        ("Canon", "camera.fill")
    ]

    /// "Sports & Outdoors" intentionally has no sample items.
    static let categories: [Entry] = [
        ("Electronics", "bolt"),
        ("Furniture", "chair"),
        ("Appliances", "washer"),
        ("Tools", "hammer"),
        ("Sports & Outdoors", "figure.run"),
        ("Garden", "leaf")
    ]

    static let owners = ["Marcus", "Anna", "Lisa", "Tom"]
}
