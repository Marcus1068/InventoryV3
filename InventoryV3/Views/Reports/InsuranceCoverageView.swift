//
//  InsuranceCoverageView.swift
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

/// The inventory value against the sum insured, with a warning when it is too low.
struct InsuranceCoverageView: View {
    let coverage: InsuranceCoverage
    /// The bar colour while the coverage is fine.
    var tint: Color = .accentColor

    private var currency: FloatingPointFormatStyle<Double>.Currency {
        .currency(code: InventoryItemPresentation.currencyCode)
    }

    private var statusColor: Color {
        switch coverage.status {
        case .covered: tint
        case .nearLimit: .orange
        case .underinsured: .red
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Gauge(value: min(coverage.ratio, 1)) {
                Text("Sum Insured")
            } currentValueLabel: {
                Text(coverage.ratio, format: .percent.precision(.fractionLength(0)))
            }
            .tint(statusColor)
            LabeledContent("Sum Insured", value: coverage.insuredSum, format: currency)
                .font(.subheadline)
            Label {
                switch coverage.status {
                case .covered:
                    Text("Covered, with \(coverage.headroom, format: currency) to spare.")
                case .nearLimit:
                    Text("Close to the sum insured. Check your policy before buying more.")
                case .underinsured:
                    Text("""
                        Your items are worth \(coverage.shortfall, format: currency) more than the sum insured. \
                        After a loss, the insurance may pay only part of it.
                        """)
                }
            } icon: {
                Image(systemName: coverage.status == .covered ? "checkmark.shield" : "exclamationmark.triangle.fill")
            }
            .font(.subheadline)
            .foregroundStyle(coverage.status == .covered ? Color.secondary : statusColor)
        }
    }
}
