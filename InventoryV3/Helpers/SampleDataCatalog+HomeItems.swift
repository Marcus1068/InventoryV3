//
//  SampleDataCatalog+HomeItems.swift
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

nonisolated extension SampleDataCatalog {
    /// Items in the living rooms of the house.
    static let homeItems: [SampleItemSpec] = livingRoomItems + kitchenItems + bedroomItems + studyItems
        + childrenAndBathroomItems

    private static let livingRoomItems: [SampleItemSpec] = [
        SampleItemSpec(
            name: SampleText("OLED TV 65\"", "OLED-Fernseher 65\""), symbol: "tv", color: .blue,
            room: "Living Room", category: "Electronics", owner: "Shared", price: 2199,
            brand: "LG", serial: "504RMQZ3K118", warrantyMonths: 24, purchasedDaysAgo: 670,
            remark: SampleText("Wall-mounted, model OLED65C3", "An der Wand montiert, Modell OLED65C3"),
            hasReceipt: true, hasTypePlate: true
        ),
        SampleItemSpec(
            name: SampleText("Soundbar"), symbol: "hifispeaker", color: .gray,
            room: "Living Room", category: "Electronics", owner: "Shared", price: 899,
            brand: "Sony", serial: "S01-7745521", warrantyMonths: 24, purchasedDaysAgo: 670, hasReceipt: true
        ),
        SampleItemSpec(
            name: SampleText("PlayStation 5"), symbol: "gamecontroller", color: .indigo,
            room: "Living Room", category: "Electronics", owner: "Ben", price: 549,
            brand: "Sony", serial: "AJ447210833", warrantyMonths: 24, purchasedDaysAgo: 410
        ),
        SampleItemSpec(
            name: SampleText("Three-seat sofa", "3er-Sofa"), symbol: "sofa", color: .brown,
            room: "Living Room", category: "Furniture", owner: "Shared", price: 1199,
            brand: "IKEA", purchasedDaysAgo: 1500,
            remark: SampleText("Söderhamn, light grey cover", "Söderhamn, Bezug hellgrau")
        ),
        SampleItemSpec(
            name: SampleText("Armchair", "Sessel"), symbol: "chair.lounge", color: .orange,
            room: "Living Room", category: "Furniture", owner: "Shared", price: 149,
            brand: "IKEA", quantity: 2, purchasedDaysAgo: 2200
        ),
        SampleItemSpec(
            name: SampleText("Bookcase", "Bücherregal"), symbol: "books.vertical", color: .brown,
            room: "Living Room", category: "Furniture", owner: "Shared", price: 79,
            brand: "IKEA", quantity: 3, purchasedDaysAgo: 2900
        ),
        SampleItemSpec(
            name: SampleText("Oil painting, landscape", "Ölgemälde Landschaft"), symbol: "photo.artframe",
            color: .brown, room: "Living Room", category: "Art & Music", owner: "Anna", price: 1800,
            remark: SampleText("Inherited from my grandmother, valued in 2023", "Von Oma geerbt, 2023 geschätzt")
        ),
        SampleItemSpec(
            name: SampleText("Digital piano", "Digitalpiano"), symbol: "pianokeys", color: .gray,
            room: "Living Room", category: "Art & Music", owner: "Lena", price: 1899,
            brand: "Yamaha", serial: "BCZK01284", warrantyMonths: 60, purchasedDaysAgo: 900, hasReceipt: true
        )
    ]

    private static let kitchenItems: [SampleItemSpec] = [
        SampleItemSpec(
            name: SampleText("Fridge freezer", "Kühl-Gefrierkombination"), symbol: "refrigerator", color: .cyan,
            room: "Kitchen", category: "Appliances", owner: "Shared", price: 1099,
            brand: "Bosch", serial: "KGN39AIAT-8812", warrantyMonths: 24, purchasedDaysAgo: 900,
            hasReceipt: true
        ),
        SampleItemSpec(
            name: SampleText("Dishwasher", "Geschirrspüler"), symbol: "dishwasher", color: .teal,
            room: "Kitchen", category: "Appliances", owner: "Shared", price: 749,
            brand: "Siemens", serial: "SN65EX56CE-0193", warrantyMonths: 24, purchasedDaysAgo: 200,
            hasReceipt: true, hasTypePlate: true
        ),
        SampleItemSpec(
            name: SampleText("Bean-to-cup coffee machine", "Kaffeevollautomat"), symbol: "cup.and.saucer",
            color: .brown, room: "Kitchen", category: "Appliances", owner: "Shared", price: 699,
            brand: "De'Longhi", serial: "ECAM-2231-4471", warrantyMonths: 24, purchasedDaysAgo: 680,
            remark: SampleText("Descale every two months", "Alle zwei Monate entkalken"), hasReceipt: true
        ),
        SampleItemSpec(
            name: SampleText("Stand mixer", "Küchenmaschine"), symbol: "fan", color: .red,
            room: "Kitchen", category: "Appliances", owner: "Paul", price: 399,
            brand: "Bosch", serial: "MUM9-55021", warrantyMonths: 24, purchasedDaysAgo: 300
        ),
        SampleItemSpec(
            name: SampleText("Cookware set", "Topfset"), symbol: "frying.pan", color: .gray,
            room: "Kitchen", category: "Kitchenware", owner: "Shared", price: 349,
            brand: "WMF", warrantyMonths: 120, purchasedDaysAgo: 1100,
            remark: SampleText("5 pots and a frying pan, stainless steel", "5 Töpfe und eine Pfanne, Edelstahl")
        ),
        SampleItemSpec(
            name: SampleText("Wine glasses", "Weingläser"), symbol: "wineglass", color: .purple,
            room: "Kitchen", category: "Kitchenware", owner: "Shared", price: 12.5,
            quantity: 12, purchasedDaysAgo: 800, hasPhoto: false
        ),
        SampleItemSpec(
            name: SampleText("Microwave", "Mikrowelle"), symbol: "microwave", color: .gray,
            room: "Kitchen", category: "Appliances", owner: "Shared", price: 149,
            brand: "Samsung", warrantyMonths: 24, purchasedDaysAgo: 3000,
            remark: SampleText("Stopped heating, taken to the recycling centre", "Heizt nicht mehr, zum Wertstoffhof"),
            status: .disposed(daysAgo: 60)
        )
    ]

    private static let bedroomItems: [SampleItemSpec] = [
        SampleItemSpec(
            name: SampleText("Bed frame 160 × 200", "Bettgestell 160 × 200"), symbol: "bed.double", color: .indigo,
            room: "Bedroom", category: "Furniture", owner: "Shared", price: 349,
            brand: "IKEA", purchasedDaysAgo: 1600
        ),
        SampleItemSpec(
            name: SampleText("Mattress", "Matratze"), symbol: "bed.double.fill", color: .blue,
            room: "Bedroom", category: "Furniture", owner: "Shared", price: 599,
            warrantyMonths: 120, purchasedDaysAgo: 700, hasReceipt: true
        ),
        SampleItemSpec(
            name: SampleText("Wardrobe", "Kleiderschrank"), symbol: "cabinet", color: .brown,
            room: "Bedroom", category: "Furniture", owner: "Shared", price: 899,
            brand: "IKEA", purchasedDaysAgo: 1600, remark: SampleText("Pax, 250 cm wide", "Pax, 250 cm breit")
        ),
        SampleItemSpec(
            name: SampleText("Bedside table", "Nachttisch"), symbol: "lamp.table", color: .orange,
            room: "Bedroom", category: "Furniture", owner: "Shared", price: 59,
            brand: "IKEA", quantity: 2, purchasedDaysAgo: 1600
        ),
        SampleItemSpec(
            name: SampleText("Wedding rings", "Eheringe"), symbol: "circle.circle", color: .yellow,
            room: "Bedroom", category: "Jewellery & Watches", owner: "Shared", price: 890,
            quantity: 2, purchasedDaysAgo: 4000,
            remark: SampleText("18-carat gold, engraved", "18 Karat Gold, graviert"), hasReceipt: true
        ),
        SampleItemSpec(
            name: SampleText("Automatic watch", "Automatikuhr"), symbol: "watch.analog", color: .gray,
            room: "Bedroom", category: "Jewellery & Watches", owner: "Paul", price: 1149,
            brand: "Junghans", serial: "027/4501.02-88213", warrantyMonths: 24, purchasedDaysAgo: 500,
            remark: SampleText("Max Bill, leather strap", "Max Bill, Lederarmband"), hasReceipt: true
        ),
        SampleItemSpec(
            name: SampleText("Necklace", "Halskette"), symbol: "sparkles", color: .pink,
            room: "Bedroom", category: "Jewellery & Watches", owner: "Anna", price: 450,
            remark: SampleText("Gift, white gold", "Geschenk, Weißgold")
        )
    ]

    private static let studyItems: [SampleItemSpec] = [
        SampleItemSpec(
            name: SampleText("MacBook Pro 14\""), symbol: "laptopcomputer", color: .gray,
            room: "Study", category: "Electronics", owner: "Paul", price: 2399,
            brand: "Apple", serial: "C02FX4MJQ6L4", warrantyMonths: 24, purchasedDaysAgo: 120,
            remark: SampleText("M4 Pro, 1 TB", "M4 Pro, 1 TB"), hasReceipt: true, hasTypePlate: true
        ),
        SampleItemSpec(
            name: SampleText("Monitor 27\""), symbol: "display", color: .blue,
            room: "Study", category: "Electronics", owner: "Paul", price: 499,
            brand: "LG", serial: "312NTKF8C441", warrantyMonths: 24, purchasedDaysAgo: 400
        ),
        SampleItemSpec(
            name: SampleText("Office chair", "Bürostuhl"), symbol: "chair", color: .gray,
            room: "Study", category: "Furniture", owner: "Paul", price: 429,
            warrantyMonths: 60, purchasedDaysAgo: 800
        ),
        SampleItemSpec(
            name: SampleText("Printer", "Drucker"), symbol: "printer", color: .gray,
            room: "Study", category: "Electronics", owner: "Shared", price: 179,
            brand: "Canon", serial: "KMLB09412", warrantyMonths: 24, purchasedDaysAgo: 1500
        ),
        SampleItemSpec(
            name: SampleText("iPad Air"), symbol: "ipad", color: .purple,
            room: "Study", category: "Electronics", owner: "Lena", price: 699,
            brand: "Apple", serial: "DMPWK2LQ1F7Y", warrantyMonths: 12, purchasedDaysAgo: 320
        ),
        SampleItemSpec(
            name: SampleText("Mirrorless camera", "Systemkamera"), symbol: "camera", color: .gray,
            room: "Study", category: "Electronics", owner: "Paul", price: 2499,
            brand: "Canon", serial: "023021004417", warrantyMonths: 24, purchasedDaysAgo: 300,
            remark: SampleText("EOS R6 Mark II with 24–105 mm lens", "EOS R6 Mark II mit Objektiv 24–105 mm"),
            hasReceipt: true,
            status: .lent(borrower: SampleText("Jonas (neighbour)", "Jonas (Nachbar)"), daysAgo: 10, dueInDays: 4)
        ),
        SampleItemSpec(
            name: SampleText("iPhone 12"), symbol: "iphone", color: .blue,
            room: "Study", category: "Electronics", owner: "Anna", price: 899,
            brand: "Apple", serial: "F2LDK7P1N72J", warrantyMonths: 24, purchasedDaysAgo: 1800,
            status: .sold(daysAgo: 120, price: 280)
        )
    ]

    private static let childrenAndBathroomItems: [SampleItemSpec] = [
        SampleItemSpec(
            name: SampleText("Nintendo Switch OLED"), symbol: "gamecontroller", color: .red,
            room: "Children's Room", category: "Electronics", owner: "Ben", price: 349,
            brand: "Nintendo", serial: "XTW70028114522", warrantyMonths: 24, purchasedDaysAgo: 500
        ),
        SampleItemSpec(
            name: SampleText("LEGO Technic sets", "LEGO-Technic-Sets"), symbol: "cube", color: .yellow,
            room: "Children's Room", category: "Sports & Leisure", owner: "Ben", price: 120,
            quantity: 3, purchasedDaysAgo: 365
        ),
        SampleItemSpec(
            name: SampleText("Children's desk", "Kinderschreibtisch"), symbol: "lamp.desk", color: .pink,
            room: "Children's Room", category: "Furniture", owner: "Lena", price: 199,
            brand: "IKEA", purchasedDaysAgo: 900
        ),
        SampleItemSpec(
            name: SampleText("Children's bike", "Kinderfahrrad"), symbol: "bicycle", color: .green,
            room: "Children's Room", category: "Sports & Leisure", owner: "Ben", price: 399,
            brand: "Cube", purchasedDaysAgo: 1500,
            remark: SampleText("Outgrown, given to cousin Mia", "Zu klein, an Cousine Mia"),
            status: .givenAway(daysAgo: 200)
        ),
        SampleItemSpec(
            name: SampleText("Hair dryer", "Haartrockner"), symbol: "wind", color: .pink,
            room: "Bathroom", category: "Appliances", owner: "Anna", price: 449,
            brand: "Dyson", serial: "HD08-ZX3-KA4471", warrantyMonths: 24, purchasedDaysAgo: 500
        ),
        SampleItemSpec(
            name: SampleText("Cordless vacuum cleaner", "Akku-Staubsauger"), symbol: "fan", color: .purple,
            room: "Hallway", category: "Appliances", owner: "Shared", price: 699,
            brand: "Dyson", serial: "SV22-EU-MAA1290", warrantyMonths: 24, purchasedDaysAgo: 250
        ),
        SampleItemSpec(
            name: SampleText("Shoe cabinet", "Schuhschrank"), symbol: "cabinet", color: .gray,
            room: "Hallway", category: "Furniture", owner: "Shared", price: 199,
            brand: "IKEA", purchasedDaysAgo: 2000
        )
    ]
}
