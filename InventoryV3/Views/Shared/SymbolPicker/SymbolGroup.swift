//
//  SymbolGroup.swift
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

/// A group of symbols in the symbol picker, shown under its own heading.
nonisolated enum SymbolGroup: String, CaseIterable, Identifiable, Sendable {
    case general
    case rooms
    case furniture
    case kitchen
    case electronics
    case media
    case hobby
    case sports
    case clothing
    case tools
    case vehicles
    case valuables
    case health
    case animals

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .general: "General"
        case .rooms: "Rooms & Buildings"
        case .furniture: "Furniture & Lighting"
        case .kitchen: "Kitchen & Household"
        case .electronics: "Electronics"
        case .media: "Photo, Music & Media"
        case .hobby: "Games & Hobbies"
        case .sports: "Sports & Outdoors"
        case .clothing: "Clothing & Accessories"
        case .tools: "Tools & Garden"
        case .vehicles: "Vehicles"
        case .valuables: "Documents & Valuables"
        case .health: "Health & Care"
        case .animals: "Pets & Kids"
        }
    }

    /// Words that find the whole group, in English and German, besides its title.
    var searchTerms: String {
        switch self {
        case .general: "general allgemein sonstiges other"
        case .rooms: "rooms buildings räume gebäude zimmer haus"
        case .furniture: "furniture lighting möbel licht lampen beleuchtung"
        case .kitchen: "kitchen household küche haushalt geräte appliances"
        case .electronics: "electronics computer elektronik technik"
        case .media: "photo music media foto musik medien bücher books"
        case .hobby: "games hobbies spiele hobby basteln"
        case .sports: "sports outdoors sport freizeit draußen"
        case .clothing: "clothing accessories kleidung schmuck mode"
        case .tools: "tools garden werkzeug garten heimwerken"
        case .vehicles: "vehicles fahrzeuge verkehr"
        case .valuables: "documents valuables dokumente wertsachen geld"
        case .health: "health care gesundheit pflege medizin"
        case .animals: "pets kids animals haustiere kinder tiere"
        }
    }

    /// The symbols in this group.
    var entries: [SymbolEntry] { SymbolCatalog.entries[self] ?? [] }
}
