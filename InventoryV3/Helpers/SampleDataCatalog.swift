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

import Foundation

/// The demo household created by "Load Sample Data" and used by the previews: a family of four
/// in a house with a garden, with things in every state the app knows.
nonisolated enum SampleDataCatalog {
    static let rooms: [SampleEntry] = [
        SampleEntry(name: SampleText("Living Room", "Wohnzimmer"), symbol: "sofa", color: .orange),
        SampleEntry(name: SampleText("Kitchen", "Küche"), symbol: "fork.knife", color: .red),
        SampleEntry(name: SampleText("Bedroom", "Schlafzimmer"), symbol: "bed.double", color: .indigo),
        SampleEntry(name: SampleText("Study", "Arbeitszimmer"), symbol: "desktopcomputer", color: .blue),
        SampleEntry(name: SampleText("Children's Room", "Kinderzimmer"), symbol: "gamecontroller", color: .pink),
        SampleEntry(name: SampleText("Bathroom", "Bad"), symbol: "shower", color: .cyan),
        SampleEntry(name: SampleText("Hallway", "Flur"), symbol: "door.left.hand.closed", color: .gray),
        SampleEntry(name: SampleText("Basement", "Keller"), symbol: "archivebox", color: .brown),
        SampleEntry(name: SampleText("Garage", "Garage"), symbol: "car", color: .teal),
        SampleEntry(name: SampleText("Garden", "Garten"), symbol: "leaf", color: .green)
    ]

    static let categories: [SampleEntry] = [
        SampleEntry(name: SampleText("Electronics", "Elektronik"), symbol: "bolt", color: .blue),
        SampleEntry(name: SampleText("Appliances", "Haushaltsgeräte"), symbol: "washer", color: .teal),
        SampleEntry(name: SampleText("Kitchenware", "Küchenbedarf"), symbol: "cup.and.saucer", color: .red),
        SampleEntry(name: SampleText("Furniture", "Möbel"), symbol: "chair", color: .brown),
        SampleEntry(name: SampleText("Jewellery & Watches", "Schmuck & Uhren"), symbol: "sparkles", color: .purple),
        SampleEntry(name: SampleText("Art & Music", "Kunst & Musik"), symbol: "paintpalette", color: .indigo),
        SampleEntry(name: SampleText("Sports & Leisure", "Sport & Freizeit"), symbol: "figure.run", color: .green),
        SampleEntry(name: SampleText("Tools", "Werkzeug"), symbol: "hammer", color: .orange),
        SampleEntry(name: SampleText("Garden", "Garten"), symbol: "leaf", color: .mint)
    ]

    static let brands: [SampleEntry] = [
        SampleEntry(name: SampleText("Apple"), symbol: "applelogo"),
        SampleEntry(name: SampleText("Samsung"), symbol: "tv"),
        SampleEntry(name: SampleText("Sony"), symbol: "headphones"),
        SampleEntry(name: SampleText("LG"), symbol: "display"),
        SampleEntry(name: SampleText("Canon"), symbol: "camera.fill"),
        SampleEntry(name: SampleText("Nintendo"), symbol: "gamecontroller"),
        SampleEntry(name: SampleText("Bosch"), symbol: "wrench.and.screwdriver"),
        SampleEntry(name: SampleText("Siemens"), symbol: "dishwasher"),
        SampleEntry(name: SampleText("Miele"), symbol: "washer.fill"),
        SampleEntry(name: SampleText("De'Longhi"), symbol: "cup.and.saucer"),
        SampleEntry(name: SampleText("WMF"), symbol: "fork.knife"),
        SampleEntry(name: SampleText("Dyson"), symbol: "wind"),
        SampleEntry(name: SampleText("IKEA"), symbol: "house"),
        SampleEntry(name: SampleText("Yamaha"), symbol: "music.note"),
        SampleEntry(name: SampleText("Junghans"), symbol: "clock"),
        SampleEntry(name: SampleText("Cube"), symbol: "bicycle"),
        SampleEntry(name: SampleText("Makita"), symbol: "hammer.fill"),
        SampleEntry(name: SampleText("Gardena"), symbol: "leaf"),
        SampleEntry(name: SampleText("Weber"), symbol: "flame")
    ]

    /// The family, and "Shared" for things that belong to the whole household.
    static let owners: [SampleEntry] = [
        SampleEntry(name: SampleText("Shared", "Gemeinsam")),
        SampleEntry(name: SampleText("Anna")),
        SampleEntry(name: SampleText("Paul")),
        SampleEntry(name: SampleText("Lena")),
        SampleEntry(name: SampleText("Ben"))
    ]

    /// Every item: the house first, then the basement, garage and garden.
    static let items: [SampleItemSpec] = homeItems + outsideItems
}
