//
//  SerialNumberTextTests.swift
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

import Testing
@testable import InventoryV3

@Suite("Scanned serial numbers")
struct SerialNumberTextTests {
    @Test("Labels and separators in front are dropped", arguments: [
        ("S/N: C02XK1ABJGH5", "C02XK1ABJGH5"),
        ("Serial No. 4711-0815", "4711-0815"),
        ("SERIAL NUMBER:  AB 12 34", "AB 12 34"),
        ("Seriennummer: 123456", "123456"),
        ("Serien-Nr. 98765", "98765"),
        ("SN 7EFGH5678", "7EFGH5678"),
        ("  XYZ-123.  ", "XYZ-123")
    ])
    func labels(scanned: String, expected: String) {
        #expect(SerialNumberText.cleaned(scanned) == expected)
    }

    @Test("A serial number that merely starts like a label stays whole")
    func noLabel() {
        #expect(SerialNumberText.cleaned("SN7EFGH5678") == "SN7EFGH5678")
        #expect(SerialNumberText.cleaned("serialport9") == "serialport9")
    }

    @Test("Only a label leaves nothing")
    func onlyLabel() {
        #expect(SerialNumberText.cleaned("S/N:").isEmpty)
        #expect(SerialNumberText.cleaned("   ").isEmpty)
    }
}
