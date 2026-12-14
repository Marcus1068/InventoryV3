//
//  SampleDataResult.swift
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

/// Summary of what `SampleDataGenerator.generate(in:)` added to the store.
struct SampleDataResult {
    let itemsInserted: Int
    let itemsSkipped: Int
    let supportingInserted: Int  // rooms + brands + categories + owners that were new

    var nothingAdded: Bool { itemsInserted == 0 && supportingInserted == 0 }
}
