//
//  CompletenessReportTests.swift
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
import Testing
@testable import InventoryV3

@Suite("Completeness report")
struct CompletenessReportTests {
    let store: TestModelStore

    init() throws {
        store = try TestModelStore()
    }

    /// An item with every detail.
    @discardableResult
    private func completeItem(_ name: String) -> InventoryItem {
        let item = store.item(name, price: 100)
        item.imageData = Data([1])
        item.pdfData = Data([2])
        item.serialNumber = "SN"
        item.purchaseDate = .now
        return item
    }

    @Test("A complete item lacks nothing")
    func complete() throws {
        completeItem("Full")
        let report = CompletenessReport(items: try store.items())
        #expect(report.entries.isEmpty)
        #expect(report.completeCount == 1)
    }

    @Test("Missing details are found and items lacking most come first")
    func missing() throws {
        let partly = completeItem("Partly")
        partly.serialNumber = "  "
        store.item("Bare")

        let report = CompletenessReport(items: try store.items())
        #expect(report.itemCount == 2)
        #expect(report.completeCount == 0)
        #expect(report.entries.map(\.item.name) == ["Bare", "Partly"])
        #expect(report.entries[0].missing == MissingDetail.allCases)
        #expect(report.entries[1].missing == [.serialNumber])
        #expect(report.count(missing: .serialNumber) == 2)
        #expect(report.count(missing: .photo) == 1)
        #expect(report.entries(missing: .photo).map(\.item.name) == ["Bare"])
        #expect(report.entries(missing: nil).count == 2)
    }

    @Test("The printed report groups the incomplete items by room and keeps what each lacks")
    func roomGroups() throws {
        let kitchen = store.room("Kitchen")
        let office = store.room("Office")
        completeItem("Full").room = kitchen
        let kettle = store.item("Kettle", price: 30, room: kitchen)
        let lamp = store.item("Lamp", price: 40, room: office)
        lamp.imageData = Data([1])
        let report = CompletenessReport(items: try store.items())

        let groups = report.roomGroups(missing: nil)
        #expect(groups.map(\.title) == ["Kitchen", "Office"])
        #expect(groups.map { $0.items.map(\.name) } == [["Kettle"], ["Lamp"]])
        #expect(report.missingDetails(of: kettle).contains(.photo))
        #expect(!report.missingDetails(of: lamp).contains(.photo))

        let withoutPhoto = report.roomGroups(missing: .photo)
        #expect(withoutPhoto.map(\.title) == ["Kitchen"])
    }

    @Test("A complete item lacks no details in the printed report")
    func missingDetailsOfCompleteItem() throws {
        let full = completeItem("Full")
        let report = CompletenessReport(items: try store.items())
        #expect(report.missingDetails(of: full).isEmpty)
    }
}
