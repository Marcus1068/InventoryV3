//
//  ReportNoteToneTests.swift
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
import Testing
@testable import InventoryV3

@Suite("Report note colours")
struct ReportNoteToneTests {
    let now = Date(timeIntervalSince1970: 1_800_000_000)
    let day: TimeInterval = 24 * 60 * 60

    @Test("Warranties are grey while running, orange in the last 90 days and red once ended")
    func warranty() {
        #expect(ReportNoteTone.warranty(endingAt: nil, now: now) == .standard)
        #expect(ReportNoteTone.warranty(endingAt: now.addingTimeInterval(200 * day), now: now) == .standard)
        #expect(ReportNoteTone.warranty(endingAt: now.addingTimeInterval(91 * day), now: now) == .standard)
        #expect(ReportNoteTone.warranty(endingAt: now.addingTimeInterval(89 * day), now: now) == .warning)
        #expect(ReportNoteTone.warranty(endingAt: now.addingTimeInterval(1), now: now) == .warning)
        #expect(ReportNoteTone.warranty(endingAt: now, now: now) == .critical)
        #expect(ReportNoteTone.warranty(endingAt: now.addingTimeInterval(-day), now: now) == .critical)
    }

    @MainActor
    @Test("The inventory report says when a warranty has ended")
    func endedNote() throws {
        let store = try TestModelStore()
        let item = store.item("Kettle")
        item.purchaseDate = now.addingTimeInterval(-800 * day)
        item.warrantyMonths = 24
        let ended = try #require(InventoryReportContent.warrantyNote(for: item, now: now))
        let yearBefore = now.addingTimeInterval(-400 * day)
        let running = try #require(InventoryReportContent.warrantyNote(for: item, now: yearBefore))
        #expect(ended != running)
        #expect(ReportNoteTone.warranty(of: item, now: now) == .critical)
    }
}
