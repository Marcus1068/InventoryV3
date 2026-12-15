//
//  MonogramTests.swift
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

import Testing
@testable import InventoryV3

@Suite("Owner monogram")
struct MonogramTests {
    @Test("Initials of the first and last word, upper-cased", arguments: [
        ("Anna Schmidt", "AS"),
        ("Anna Maria Schmidt", "AS"),
        ("lisa", "L"),
        ("  Tom   Berger ", "TB"),
        ("Jean-Luc Picard", "JP"),
        ("Ölaf Ärger", "ÖÄ")
    ])
    func initials(name: String, expected: String) {
        #expect(Monogram.initials(for: name) == expected)
    }

    @Test("A blank name has no initials, so the owner card shows the symbol instead")
    func blank() {
        #expect(Monogram.initials(for: "   ").isEmpty)
        let owner = Owner()
        owner.name = " "
        #expect(owner.coverMonogram == nil)
    }
}
