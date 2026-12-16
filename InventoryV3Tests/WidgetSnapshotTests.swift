//
//  WidgetSnapshotTests.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 16.12.26.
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
import Testing
@testable import InventoryV3

@Suite("Widget summary")
struct WidgetSnapshotTests {
    let store: TestModelStore
    let calendar = Calendar(identifier: .gregorian)
    let now = Date(timeIntervalSince1970: 1_800_000_000)

    init() throws {
        store = try TestModelStore()
    }

    private func item(_ name: String, price: Double = 0, warrantyEndsInDays days: Int? = nil) -> InventoryItem {
        let item = store.item(name, price: price)
        if let days {
            // A one-month warranty bought so that it ends `days` from now.
            item.warrantyMonths = 1
            let end = calendar.date(byAdding: .day, value: days, to: now) ?? now
            item.purchaseDate = calendar.date(byAdding: .month, value: -1, to: end)
        }
        return item
    }

    private func snapshot(of items: [InventoryItem], roomCount: Int = 0) -> WidgetSnapshot {
        WidgetSnapshot(items: items, roomCount: roomCount, currencyCode: "EUR", now: now, calendar: calendar)
    }

    @Test("Totals count only items in stock, with their quantity")
    func totals() throws {
        let chairs = item("Chair", price: 50)
        chairs.quantity = 4
        _ = item("Table", price: 300)
        let sold = item("Old TV", price: 900)
        sold.disposal = .sold

        let snapshot = snapshot(of: try store.items(), roomCount: 3)
        #expect(snapshot.totalValue == 500)
        #expect(snapshot.itemCount == 2)
        #expect(snapshot.roomCount == 3)
    }

    @Test("Warranties ending in the next weeks are listed soonest first; others are left out")
    func warranties() throws {
        _ = item("Later", warrantyEndsInDays: 40)
        _ = item("Soon", warrantyEndsInDays: 5)
        _ = item("Far", warrantyEndsInDays: 200)
        _ = item("Ended", warrantyEndsInDays: -3)

        let snapshot = snapshot(of: try store.items())
        #expect(snapshot.expiringWarranties.map(\.name) == ["Soon", "Later"])
    }

    @Test("Lent items name the person they are lent to")
    func lent() throws {
        let drill = item("Drill")
        drill.lentTo = "Anna"
        drill.lentDate = now
        _ = item("Ladder")

        let snapshot = snapshot(of: try store.items())
        #expect(snapshot.lentItems.map(\.person) == ["Anna"])
    }

    @Test("Two summaries that differ only in their time count as the same")
    func sameContent() {
        var later = WidgetSnapshot.empty
        later.updated = now
        #expect(WidgetSnapshot.empty.isSameContent(as: later))
        later.itemCount = 1
        #expect(!WidgetSnapshot.empty.isSameContent(as: later))
    }
}
