//
//  ReportSummaryTests.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 17.12.26.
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
import Testing
@testable import InventoryV3

@Suite("Report summary")
@MainActor
struct ReportSummaryTests {
    @Test("Counts items, rooms and running warranties and adds up the value")
    func figures() throws {
        let store = try TestModelStore()
        let kitchen = store.room("Kitchen")
        let office = store.room("Office")
        let now = Date(timeIntervalSince1970: 1_000_000)
        let kettle = store.item("Kettle", price: 40, room: kitchen)
        kettle.purchaseDate = now.addingTimeInterval(-30 * 86_400)
        kettle.warrantyMonths = 24
        let toaster = store.item("Toaster", price: 60, room: kitchen)
        toaster.purchaseDate = now.addingTimeInterval(-3 * 365 * 86_400)
        toaster.warrantyMonths = 12
        store.item("Desk", price: 300, room: office)
        store.item("Lamp", price: 20)

        let summary = ReportSummary(items: try store.items(), now: now)

        #expect(summary.itemCount == 4)
        #expect(summary.totalValue == 420)
        #expect(summary.roomCount == 2)
        #expect(summary.activeWarrantyCount == 1)
    }

    @Test("An empty report has zero everywhere")
    func empty() {
        let summary = ReportSummary(items: [])
        #expect(summary == ReportSummary(items: [], now: .distantFuture))
        #expect(summary.itemCount == 0)
        #expect(summary.totalValue == 0)
    }
}
