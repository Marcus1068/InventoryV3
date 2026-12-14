//
//  SampleDataCatalog+Items.swift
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

import UIKit

extension SampleDataCatalog {

    /// The 50 demo inventory items.
    static let items: [SampleItemSpec] = [
        SampleItemSpec(
            name: "MacBook Pro", price: 2499.00, serial: "C02XG1YCHV2Q", warrantyMonths: 24, daysAgo: 5,
            remark: "Work laptop", symbol: "laptopcomputer", color: .systemBlue,
            room: "Office", brand: "Apple", category: "Electronics", owner: "Marcus"
        ),
        SampleItemSpec(
            name: "iPhone 15", price: 999.00, serial: "DNPXQ2M3LFWP", warrantyMonths: 12, daysAgo: 30,
            remark: "Personal phone", symbol: "iphone", color: .systemIndigo,
            room: "Living Room", brand: "Apple", category: "Electronics", owner: "Marcus"
        ),
        SampleItemSpec(
            name: "iPad Pro 13\"", price: 1299.00, serial: "DMPPQ4YCHV3R", warrantyMonths: 12, daysAgo: 60,
            remark: "M4 chip, Wi-Fi", symbol: "ipad", color: .systemBlue,
            room: "Living Room", brand: "Apple", category: "Electronics", owner: "Anna"
        ),
        SampleItemSpec(
            name: "Apple Watch Series 10", price: 499.00, serial: "G8WJK2PLMN4T", warrantyMonths: 12, daysAgo: 15,
            remark: "Titanium case", symbol: "applewatch", color: .systemGray,
            room: "Bedroom", brand: "Apple", category: "Electronics", owner: "Marcus"
        ),
        SampleItemSpec(
            name: "Apple AirPods Pro", price: 279.00, serial: "H9LKQ3RTXV5M", warrantyMonths: 12, daysAgo: 90,
            remark: "2nd generation, MagSafe", symbol: "airpodspro", color: .systemBlue,
            room: "Office", brand: "Apple", category: "Electronics", owner: "Marcus"
        ),
        SampleItemSpec(
            name: "Apple HomePod mini", price: 99.00, serial: "J2MNP7STWY8K", warrantyMonths: 12, daysAgo: 150,
            remark: "Kitchen speaker", symbol: "homepod.mini", color: .systemGray,
            room: "Kitchen", brand: "Apple", category: "Electronics", owner: "Anna"
        ),
        SampleItemSpec(
            name: "Apple TV 4K", price: 149.00, serial: "K3NQR8UVZX9L", warrantyMonths: 12, daysAgo: 200,
            remark: "3rd generation, Wi-Fi + Ethernet", symbol: "tv", color: .systemBlue,
            room: "Living Room", brand: "Apple", category: "Electronics", owner: "Anna"
        ),
        SampleItemSpec(
            name: "Apple Mac mini", price: 699.00, serial: "C02YR4TZHV1B", warrantyMonths: 24, daysAgo: 45,
            remark: "M4 chip, 16 GB RAM", symbol: "desktopcomputer", color: .systemGray,
            room: "Office", brand: "Apple", category: "Electronics", owner: "Tom"
        ),
        SampleItemSpec(
            name: "Samsung QLED TV", price: 1299.00, serial: "SN8K34LMN23", warrantyMonths: 24, daysAgo: 90,
            remark: "65\" living room TV", symbol: "tv", color: .systemTeal,
            room: "Living Room", brand: "Samsung", category: "Electronics", owner: "Anna"
        ),
        SampleItemSpec(
            name: "Samsung Galaxy S24 Ultra", price: 1199.00, serial: "R9WXZ5ABCD12", warrantyMonths: 24, daysAgo: 20,
            remark: "512 GB", symbol: "iphone", color: .systemBlue,
            room: "Dining Room", brand: "Samsung", category: "Electronics", owner: "Tom"
        ),
        SampleItemSpec(
            name: "Samsung Galaxy Tab S9", price: 799.00, serial: "T4YZA6BCDE34", warrantyMonths: 24, daysAgo: 110,
            remark: "11\", Wi-Fi", symbol: "ipad", color: .systemBlue,
            room: "Children's Room", brand: "Samsung", category: "Electronics", owner: "Tom"
        ),
        SampleItemSpec(
            name: "Sony WH-1000XM5", price: 349.00, serial: "SN4ABCD1234", warrantyMonths: 12, daysAgo: 45,
            remark: "Noise-cancelling headphones", symbol: "headphones", color: .systemPurple,
            room: "Bedroom", brand: "Sony", category: "Electronics", owner: "Marcus"
        ),
        SampleItemSpec(
            name: "Sony Bravia 55\"", price: 899.00, serial: "SN7EFGH5678", warrantyMonths: 24, daysAgo: 300,
            remark: "OLED, bedroom TV", symbol: "tv", color: .systemTeal,
            room: "Bedroom", brand: "Sony", category: "Electronics", owner: "Anna"
        ),
        SampleItemSpec(
            name: "Sony PlayStation 5", price: 499.00, serial: "SN2IJKL9012", warrantyMonths: 12, daysAgo: 250,
            remark: "Disc edition", symbol: "gamecontroller", color: .systemPurple,
            room: "Living Room", brand: "Sony", category: "Electronics", owner: "Tom"
        ),
        SampleItemSpec(
            name: "LG OLED Monitor 27\"", price: 699.00, serial: "LG3MNOP3456", warrantyMonths: 24, daysAgo: 55,
            remark: "4K, USB-C", symbol: "display", color: .systemBlue,
            room: "Office", brand: "LG", category: "Electronics", owner: "Marcus"
        ),
        SampleItemSpec(
            name: "LG Soundbar", price: 349.00, serial: "LG5QRST7890", warrantyMonths: 24, daysAgo: 130,
            remark: "3.1.2 ch, Dolby Atmos", symbol: "speaker.wave.3", color: .systemTeal,
            room: "Living Room", brand: "LG", category: "Electronics", owner: "Tom"
        ),
        SampleItemSpec(
            name: "LG OLED TV 55\"", price: 1099.00, serial: "LG8UVWX1234", warrantyMonths: 24, daysAgo: 180,
            remark: "Bedroom TV", symbol: "tv", color: .systemTeal,
            room: "Bedroom", brand: "LG", category: "Electronics", owner: "Tom"
        ),
        SampleItemSpec(
            name: "Philips Hue Starter Kit", price: 199.00, serial: "", warrantyMonths: 24, daysAgo: 160,
            remark: "Bridge + 4 bulbs, living room", symbol: "lightbulb.fill", color: .systemYellow,
            room: "Living Room", brand: "Philips", category: "Electronics", owner: "Marcus"
        ),
        SampleItemSpec(
            name: "Philips Smart TV 43\"", price: 499.00, serial: "PH2BCDE5678", warrantyMonths: 24, daysAgo: 220,
            remark: "Ambilight, dining room", symbol: "tv", color: .systemBlue,
            room: "Dining Room", brand: "Philips", category: "Electronics", owner: "Lisa"
        ),
        SampleItemSpec(
            name: "Philips Wake-up Light", price: 89.00, serial: "", warrantyMonths: 12, daysAgo: 400,
            remark: "Sunrise alarm", symbol: "sunrise.fill", color: .systemYellow,
            room: "Bedroom", brand: "Philips", category: "Electronics", owner: "Lisa"
        ),
        SampleItemSpec(
            name: "Canon EOS R6 Mark II", price: 2499.00, serial: "CN1FGHIJ2345", warrantyMonths: 24, daysAgo: 70,
            remark: "Body only", symbol: "camera.fill", color: .systemOrange,
            room: "Office", brand: "Canon", category: "Electronics", owner: "Marcus"
        ),
        SampleItemSpec(
            name: "Canon PIXMA Printer", price: 149.00, serial: "CN4KLMN6789", warrantyMonths: 12, daysAgo: 500,
            remark: "All-in-one, A4", symbol: "printer.fill", color: .systemGray,
            room: "Office", brand: "Canon", category: "Electronics", owner: "Anna"
        ),
        SampleItemSpec(
            name: "IKEA Kallax Shelf", price: 149.00, serial: "", warrantyMonths: 0, daysAgo: 120,
            remark: "4×4 cube shelf", symbol: "square.grid.2x2", color: .systemOrange,
            room: "Living Room", brand: "IKEA", category: "Furniture", owner: "Anna"
        ),
        SampleItemSpec(
            name: "IKEA Malm Bed", price: 399.00, serial: "", warrantyMonths: 0, daysAgo: 180,
            remark: "King size with storage", symbol: "bed.double.fill", color: .systemBrown,
            room: "Bedroom", brand: "IKEA", category: "Furniture", owner: "Anna"
        ),
        SampleItemSpec(
            name: "IKEA Billy Bookcase", price: 79.00, serial: "", warrantyMonths: 0, daysAgo: 320,
            remark: "White, 80×202 cm", symbol: "books.vertical", color: .systemBrown,
            room: "Office", brand: "IKEA", category: "Furniture", owner: "Anna"
        ),
        SampleItemSpec(
            name: "IKEA Poäng Armchair", price: 149.00, serial: "", warrantyMonths: 0, daysAgo: 500,
            remark: "Birch veneer", symbol: "chair", color: .systemOrange,
            room: "Living Room", brand: "IKEA", category: "Furniture", owner: "Lisa"
        ),
        SampleItemSpec(
            name: "IKEA Hemnes Dresser", price: 249.00, serial: "", warrantyMonths: 0, daysAgo: 600,
            remark: "6-drawer, white stain", symbol: "cabinet", color: .systemBrown,
            room: "Bedroom", brand: "IKEA", category: "Furniture", owner: "Lisa"
        ),
        SampleItemSpec(
            name: "IKEA Alex Desk", price: 199.00, serial: "", warrantyMonths: 0, daysAgo: 240,
            remark: "With drawers", symbol: "table.furniture", color: .systemOrange,
            room: "Children's Room", brand: "IKEA", category: "Furniture", owner: "Tom"
        ),
        SampleItemSpec(
            name: "IKEA Trofast Storage", price: 99.00, serial: "", warrantyMonths: 0, daysAgo: 350,
            remark: "Kids toy storage", symbol: "square.grid.2x2", color: .systemBlue,
            room: "Children's Room", brand: "IKEA", category: "Furniture", owner: "Tom"
        ),
        SampleItemSpec(
            name: "IKEA Pax Wardrobe", price: 599.00, serial: "", warrantyMonths: 0, daysAgo: 700,
            remark: "200×236 cm, with sliding doors", symbol: "cabinet", color: .systemBrown,
            room: "Bedroom", brand: "IKEA", category: "Furniture", owner: "Anna"
        ),
        SampleItemSpec(
            name: "DeWalt Workbench", price: 349.00, serial: "", warrantyMonths: 0, daysAgo: 280,
            remark: "Folding, heavy duty", symbol: "table.furniture", color: .systemYellow,
            room: "Garage", brand: "DeWalt", category: "Furniture", owner: "Marcus"
        ),
        SampleItemSpec(
            name: "Bosch Dishwasher", price: 799.00, serial: "BSH00234AXY", warrantyMonths: 24, daysAgo: 365,
            remark: "A+++ energy class", symbol: "washer.fill", color: .systemGreen,
            room: "Kitchen", brand: "Bosch", category: "Appliances", owner: "Anna"
        ),
        SampleItemSpec(
            name: "Samsung Refrigerator", price: 999.00, serial: "RF23A9771SR", warrantyMonths: 24, daysAgo: 400,
            remark: "Side-by-side, 600 L", symbol: "refrigerator.fill", color: .systemCyan,
            room: "Kitchen", brand: "Samsung", category: "Appliances", owner: "Anna"
        ),
        SampleItemSpec(
            name: "Bosch Built-in Oven", price: 649.00, serial: "BSH55OVN123", warrantyMonths: 24, daysAgo: 550,
            remark: "Pyrolytic self-cleaning", symbol: "oven.fill", color: .systemOrange,
            room: "Kitchen", brand: "Bosch", category: "Appliances", owner: "Anna"
        ),
        SampleItemSpec(
            name: "Dyson V15 Detect", price: 699.00, serial: "DY6RSTU4567", warrantyMonths: 24, daysAgo: 85,
            remark: "Cordless, laser dust detection", symbol: "wind", color: .systemBlue,
            room: "Living Room", brand: "Dyson", category: "Appliances", owner: "Anna"
        ),
        SampleItemSpec(
            name: "Dyson Airwrap", price: 499.00, serial: "DY3VWXY8901", warrantyMonths: 24, daysAgo: 140,
            remark: "Complete Long", symbol: "wand.and.stars", color: .systemPink,
            room: "Bathroom", brand: "Dyson", category: "Appliances", owner: "Lisa"
        ),
        SampleItemSpec(
            name: "Miele Washing Machine", price: 999.00, serial: "MI7ZABC2345", warrantyMonths: 24, daysAgo: 420,
            remark: "W1, 9 kg, A+++", symbol: "washer", color: .systemBlue,
            room: "Bathroom", brand: "Miele", category: "Appliances", owner: "Anna"
        ),
        SampleItemSpec(
            name: "Miele Tumble Dryer", price: 849.00, serial: "MI4DEFG6789", warrantyMonths: 24, daysAgo: 420,
            remark: "T1, heat pump", symbol: "dryer.fill", color: .systemGray,
            room: "Bathroom", brand: "Miele", category: "Appliances", owner: "Anna"
        ),
        SampleItemSpec(
            name: "Miele Built-in Coffee Machine", price: 1299.00, serial: "MI9HIJK0123",
            warrantyMonths: 24, daysAgo: 600,
            remark: "Fully automatic", symbol: "cup.and.saucer", color: .systemBrown,
            room: "Kitchen", brand: "Miele", category: "Appliances", owner: "Anna"
        ),
        SampleItemSpec(
            name: "LG Microwave", price: 179.00, serial: "LG2LMNOP456", warrantyMonths: 12, daysAgo: 310,
            remark: "Combi, 42 L", symbol: "microwave", color: .systemGray,
            room: "Kitchen", brand: "LG", category: "Appliances", owner: "Lisa"
        ),
        SampleItemSpec(
            name: "Philips Air Fryer", price: 129.00, serial: "", warrantyMonths: 24, daysAgo: 190,
            remark: "XXL, 7.3 L", symbol: "flame.fill", color: .systemOrange,
            room: "Kitchen", brand: "Philips", category: "Appliances", owner: "Lisa"
        ),
        SampleItemSpec(
            name: "Philips Coffee Maker", price: 89.00, serial: "", warrantyMonths: 12, daysAgo: 450,
            remark: "12-cup filter coffee", symbol: "cup.and.saucer", color: .systemBrown,
            room: "Dining Room", brand: "Philips", category: "Appliances", owner: "Lisa"
        ),
        SampleItemSpec(
            name: "Samsung Washing Machine", price: 699.00, serial: "SM3QRST7890", warrantyMonths: 24, daysAgo: 380,
            remark: "8 kg, QuickDrive", symbol: "washer", color: .systemBlue,
            room: "Bathroom", brand: "Samsung", category: "Appliances", owner: "Tom"
        ),
        SampleItemSpec(
            name: "Bosch Chest Freezer", price: 399.00, serial: "BSH22FRZ456", warrantyMonths: 24, daysAgo: 650,
            remark: "200 L", symbol: "thermometer.snowflake", color: .systemCyan,
            room: "Basement", brand: "Bosch", category: "Appliances", owner: "Anna"
        ),
        SampleItemSpec(
            name: "Bosch Cordless Drill", price: 129.00, serial: "BSH9923KL1", warrantyMonths: 24, daysAgo: 200,
            remark: "18 V, includes 2 batteries", symbol: "wrench.and.screwdriver.fill", color: .systemRed,
            room: "Garage", brand: "Bosch", category: "Tools", owner: "Marcus"
        ),
        SampleItemSpec(
            name: "Bosch Angle Grinder", price: 99.00, serial: "BSH44AGR789", warrantyMonths: 24, daysAgo: 410,
            remark: "125 mm, 1400 W", symbol: "gear.circle.fill", color: .systemRed,
            room: "Garage", brand: "Bosch", category: "Tools", owner: "Marcus"
        ),
        SampleItemSpec(
            name: "DeWalt Jigsaw", price: 169.00, serial: "DW5UVWX1234", warrantyMonths: 36, daysAgo: 260,
            remark: "18 V cordless", symbol: "scissors", color: .systemYellow,
            room: "Garage", brand: "DeWalt", category: "Tools", owner: "Marcus"
        ),
        SampleItemSpec(
            name: "DeWalt Circular Saw", price: 219.00, serial: "DW8YZAB5678", warrantyMonths: 36, daysAgo: 430,
            remark: "54 V FlexVolt", symbol: "circle.dotted.circle", color: .systemYellow,
            room: "Garage", brand: "DeWalt", category: "Tools", owner: "Marcus"
        ),
        SampleItemSpec(
            name: "Bosch Lawn Mower", price: 449.00, serial: "BSH77LMW012", warrantyMonths: 24, daysAgo: 480,
            remark: "Rotak 43, 43 cm cutting width", symbol: "leaf.fill", color: .systemGreen,
            room: "Garage", brand: "Bosch", category: "Garden", owner: "Marcus"
        ),
        SampleItemSpec(
            name: "Philips Garden Lights", price: 79.00, serial: "", warrantyMonths: 12, daysAgo: 530,
            remark: "Set of 6 spike lights", symbol: "sun.max.fill", color: .systemYellow,
            room: "Garage", brand: "Philips", category: "Garden", owner: "Tom"
        )
    ]
}
