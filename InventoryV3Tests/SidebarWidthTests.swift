//
//  SidebarWidthTests.swift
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

@Suite("Sidebar width")
struct SidebarWidthTests {
    /// A defaults suite of its own, so the tests don't touch the app's settings.
    private func makeDefaults() throws -> UserDefaults {
        let name = "SidebarWidthTests-\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: name))
        defaults.removePersistentDomain(forName: name)
        return defaults
    }

    @Test("Nothing saved means the system width")
    func nothingSaved() throws {
        #expect(SidebarWidth.stored(in: try makeDefaults()) == nil)
    }

    @Test("A saved width comes back")
    func roundTrip() throws {
        let defaults = try makeDefaults()
        SidebarWidth.save(312, in: defaults)
        #expect(SidebarWidth.stored(in: defaults) == 312)
    }

    @Test("A collapsed sidebar doesn't overwrite the saved width")
    func collapsedIgnored() throws {
        let defaults = try makeDefaults()
        SidebarWidth.save(300, in: defaults)
        SidebarWidth.save(0, in: defaults)
        SidebarWidth.save(SidebarWidth.minimum - 1, in: defaults)
        #expect(SidebarWidth.stored(in: defaults) == 300)
    }

    @Test("Widths stay within the allowed range")
    func clamped() throws {
        let defaults = try makeDefaults()
        SidebarWidth.save(2000, in: defaults)
        #expect(SidebarWidth.stored(in: defaults) == SidebarWidth.maximum)
        defaults.set(50.0, forKey: SidebarWidth.storageKey)
        #expect(SidebarWidth.stored(in: defaults) == SidebarWidth.minimum)
    }
}
