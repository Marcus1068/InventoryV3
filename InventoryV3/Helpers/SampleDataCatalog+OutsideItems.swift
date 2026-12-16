//
//  SampleDataCatalog+OutsideItems.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 16.12.26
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
    /// Items in the basement, the garage and the garden.
    static let outsideItems: [SampleItemSpec] = basementItems + garageItems + gardenItems

    private static let basementItems: [SampleItemSpec] = [
        SampleItemSpec(
            name: SampleText("Washing machine", "Waschmaschine"), symbol: "washer", color: .teal,
            room: "Basement", category: "Appliances", owner: "Shared", price: 1199,
            brand: "Miele", serial: "000/12345678", warrantyMonths: 24, purchasedDaysAgo: 700,
            remark: SampleText("W1, 9 kg", "W1, 9 kg"), hasReceipt: true, hasTypePlate: true
        ),
        SampleItemSpec(
            name: SampleText("Heat pump dryer", "Wärmepumpentrockner"), symbol: "dryer", color: .teal,
            room: "Basement", category: "Appliances", owner: "Shared", price: 999,
            brand: "Miele", serial: "000/12345991", warrantyMonths: 24, purchasedDaysAgo: 700, hasReceipt: true
        ),
        SampleItemSpec(
            name: SampleText("Chest freezer", "Gefriertruhe"), symbol: "snowflake", color: .cyan,
            room: "Basement", category: "Appliances", owner: "Shared", price: 399,
            brand: "Bosch", serial: "GCM24AWE-0072", warrantyMonths: 24, purchasedDaysAgo: 2500
        ),
        SampleItemSpec(
            name: SampleText("Skis with bindings", "Ski mit Bindung"), symbol: "figure.skiing.downhill",
            color: .blue, room: "Basement", category: "Sports & Leisure", owner: "Paul", price: 449,
            quantity: 2, purchasedDaysAgo: 1300
        ),
        SampleItemSpec(
            name: SampleText("Family tent", "Familienzelt"), symbol: "tent", color: .green,
            room: "Basement", category: "Sports & Leisure", owner: "Shared", price: 289,
            purchasedDaysAgo: 1000, remark: SampleText("Sleeps four", "Für vier Personen")
        )
    ]

    private static let garageItems: [SampleItemSpec] = [
        SampleItemSpec(
            name: SampleText("E-bike", "E-Bike"), symbol: "bicycle", color: .teal,
            room: "Garage", category: "Sports & Leisure", owner: "Anna", price: 3499,
            brand: "Cube", serial: "WCU2304187", warrantyMonths: 24, purchasedDaysAgo: 400,
            remark: SampleText("Frame number under the bottom bracket", "Rahmennummer unter dem Tretlager"),
            hasReceipt: true, hasTypePlate: true
        ),
        SampleItemSpec(
            name: SampleText("Trekking bike", "Trekkingrad"), symbol: "bicycle", color: .orange,
            room: "Garage", category: "Sports & Leisure", owner: "Paul", price: 899,
            brand: "Cube", serial: "WCU1907733", warrantyMonths: 24, purchasedDaysAgo: 1400
        ),
        SampleItemSpec(
            name: SampleText("Cordless drill", "Akkuschrauber"), symbol: "hammer", color: .teal,
            room: "Garage", category: "Tools", owner: "Paul", price: 199,
            brand: "Makita", serial: "DDF485-188213", warrantyMonths: 36, purchasedDaysAgo: 700,
            status: .lent(
                borrower: SampleText("Peter (brother-in-law)", "Peter (Schwager)"), daysAgo: 45, dueInDays: -15
            )
        ),
        SampleItemSpec(
            name: SampleText("Circular saw", "Handkreissäge"), symbol: "screwdriver", color: .teal,
            room: "Garage", category: "Tools", owner: "Paul", price: 249,
            brand: "Makita", serial: "HS7601-55104", warrantyMonths: 36, purchasedDaysAgo: 900
        ),
        SampleItemSpec(
            name: SampleText("Pressure washer", "Hochdruckreiniger"), symbol: "drop", color: .blue,
            room: "Garage", category: "Tools", owner: "Shared", price: 229,
            brand: "Bosch", warrantyMonths: 24, purchasedDaysAgo: 1200
        )
    ]

    private static let gardenItems: [SampleItemSpec] = [
        SampleItemSpec(
            name: SampleText("Robotic lawnmower", "Mähroboter"), symbol: "leaf", color: .green,
            room: "Garden", category: "Garden", owner: "Shared", price: 899,
            brand: "Gardena", serial: "SILENO-15002291", warrantyMonths: 24, purchasedDaysAgo: 500,
            hasReceipt: true
        ),
        SampleItemSpec(
            name: SampleText("Gas grill", "Gasgrill"), symbol: "flame", color: .red,
            room: "Garden", category: "Garden", owner: "Shared", price: 649,
            brand: "Weber", serial: "SP-E310-77431", warrantyMonths: 24, purchasedDaysAgo: 760
        ),
        SampleItemSpec(
            name: SampleText("Garden chairs", "Gartenstühle"), symbol: "chair", color: .mint,
            room: "Garden", category: "Garden", owner: "Shared", price: 49,
            quantity: 6, purchasedDaysAgo: 1100
        ),
        SampleItemSpec(
            name: SampleText("Garden table", "Gartentisch"), symbol: "table.furniture", color: .mint,
            room: "Garden", category: "Garden", owner: "Shared", price: 299,
            purchasedDaysAgo: 1100, hasPhoto: false
        )
    ]
}
