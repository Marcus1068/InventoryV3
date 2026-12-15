//
//  StatisticsSummary.swift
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

import SwiftUI

/// The number of items, their total value and the average price.
struct StatisticsSummary: View {
    let statistics: InventoryStatistics

    var body: some View {
        LabeledContent("Items", value: statistics.itemCount, format: .number)
        LabeledContent(
            "Total Value",
            value: statistics.totalValue,
            format: .currency(code: InventoryItemPresentation.currencyCode)
        )
        LabeledContent(
            "Average Price",
            value: statistics.averagePrice,
            format: .currency(code: InventoryItemPresentation.currencyCode)
        )
    }
}
