//
//  InsuranceCoverage.swift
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

/// How the inventory value compares with the sum insured by the household contents insurance.
struct InsuranceCoverage: Equatable {
    enum Status: Equatable {
        /// The value is well below the sum insured.
        case covered
        /// The value is at 90 % of the sum insured or more.
        case nearLimit
        /// The value is above the sum insured: a claim may not be paid in full.
        case underinsured
    }

    /// The key of the sum insured in the user defaults; 0 means none was entered.
    static let insuredSumKey = "insuredSum"
    /// From this share of the sum insured on, the coverage counts as near its limit.
    static let nearLimitRatio = 0.9

    let insuredSum: Double
    let inventoryValue: Double

    /// `nil` when no sum insured was entered.
    init?(insuredSum: Double, inventoryValue: Double) {
        guard insuredSum > 0 else { return nil }
        self.insuredSum = insuredSum
        self.inventoryValue = inventoryValue
    }

    /// The inventory value as a share of the sum insured, e.g. 0.8 for 80 %.
    var ratio: Double { inventoryValue / insuredSum }

    var status: Status {
        if ratio > 1 { return .underinsured }
        return ratio >= Self.nearLimitRatio ? .nearLimit : .covered
    }

    /// By how much the inventory value exceeds the sum insured; 0 when it does not.
    var shortfall: Double { max(0, inventoryValue - insuredSum) }

    /// What is left before the sum insured is reached; 0 when it is reached.
    var headroom: Double { max(0, insuredSum - inventoryValue) }
}
