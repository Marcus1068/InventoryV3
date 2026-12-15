//
//  SidebarDestinationTests.swift
//  InventoryV3Tests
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
import SwiftData
import Testing
@testable import InventoryV3

@Suite("Sidebar destination storage")
struct SidebarDestinationTests {
    @Test("Destinations without a payload survive scene storage", arguments: [
        SidebarDestination.allItems, .reports, .dataTransfer, .settings,
        .manage(.rooms), .manage(.brands), .manage(.categories), .manage(.owners)
    ])
    func roundTrip(destination: SidebarDestination) {
        #expect(SidebarDestination(storageData: destination.storageData) == destination)
    }

    @Test("A room destination keeps the room's identifier")
    func roomRoundTrip() throws {
        let store = try TestModelStore()
        let room = store.room("Kitchen")
        try store.context.save()
        let destination = SidebarDestination.room(room.persistentModelID)
        #expect(SidebarDestination(storageData: destination.storageData) == destination)
    }

    @Test("Missing or unreadable data restores nothing")
    func invalidData() {
        #expect(SidebarDestination(storageData: nil) == nil)
        #expect(SidebarDestination(storageData: Data("garbage".utf8)) == nil)
    }
}
