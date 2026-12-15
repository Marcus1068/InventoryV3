//
//  InsuranceCoverageTests.swift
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

import Testing
@testable import InventoryV3

@Suite("Insurance coverage")
struct InsuranceCoverageTests {
    @Test("Without a sum insured there is nothing to compare")
    func noSum() {
        #expect(InsuranceCoverage(insuredSum: 0, inventoryValue: 1000) == nil)
    }

    @Test("Covered, near the limit from 90 %, underinsured above 100 %")
    func status() throws {
        let covered = try #require(InsuranceCoverage(insuredSum: 50_000, inventoryValue: 30_000))
        #expect(covered.status == .covered)
        #expect(covered.headroom == 20_000)
        #expect(covered.shortfall == 0)

        let near = try #require(InsuranceCoverage(insuredSum: 50_000, inventoryValue: 45_000))
        #expect(near.status == .nearLimit)

        let under = try #require(InsuranceCoverage(insuredSum: 50_000, inventoryValue: 60_000))
        #expect(under.status == .underinsured)
        #expect(under.shortfall == 10_000)
        #expect(under.headroom == 0)
        #expect(under.ratio == 1.2)
    }
}
