//
//  SampleItemSpec.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 09.03.26.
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

import SwiftUI

/// Describes one demo inventory item. Room, brand, category and owner are referenced by name
/// and must match an entry in `SampleDataCatalog`.
struct SampleItemSpec {
    let name: String
    let price: Double
    let serial: String
    let warrantyMonths: Int
    let daysAgo: Int
    let remark: String
    let symbol: String
    let color: Color
    let room: String
    let brand: String
    let category: String
    let owner: String
}
