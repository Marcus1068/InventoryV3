//
//  CompletenessSummary.swift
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

/// How many items have every detail, as a bar and a sentence.
struct CompletenessSummary: View {
    let report: CompletenessReport

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            ProgressView(value: Double(report.completeCount), total: Double(max(report.itemCount, 1)))
            Text("\(report.completeCount) of \(report.itemCount) items complete")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .combine)
    }

    /// "Missing: photo, price and receipt".
    static func missingText(_ missing: [MissingDetail]) -> String {
        let names = missing.map { String(localized: $0.title) }.formatted(.list(type: .and))
        return String(localized: "Missing: \(names)")
    }
}
