//
//  SampleItemStatus.swift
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

/// Whether a sample item is at home, lent out or gone, with days counted back from today.
nonisolated enum SampleItemStatus: Sendable {
    case inStock
    /// Lent `daysAgo` days ago; due back in `dueInDays` days, negative when overdue.
    case lent(borrower: SampleText, daysAgo: Int, dueInDays: Int)
    case sold(daysAgo: Int, price: Double)
    case disposed(daysAgo: Int)
    case givenAway(daysAgo: Int)
}
