//
//  SampleReceipt.swift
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

import SwiftUI

/// A receipt for a sample item, rendered to a PDF and stored as the item's document. It says
/// plainly that it is a sample and not a real purchase. The fixed size and colours describe the
/// printed page; this view is never shown in the UI, so Dynamic Type does not apply.
struct SampleReceipt: View {
    static let size = CGSize(width: 298, height: 420)

    let spec: SampleItemSpec
    let purchaseDate: Date
    let language: SampleLanguage

    private var currencyCode: String { InventoryItemPresentation.currencyCode }
    private var total: Double { spec.price * Double(spec.quantity) }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            VStack(alignment: .leading, spacing: 2) {
                Text(verbatim: SampleText("Sample Shop", "Beispiel-Fachhandel").text(in: language))
                    .font(.headline)
                Text(verbatim: SampleText("1 Example Street, Sampletown", "Musterstraße 1, 12345 Musterstadt")
                    .text(in: language))
                    .font(.caption2)
            }
            HStack {
                Text(verbatim: SampleText("Receipt", "Rechnung").text(in: language)).bold()
                Spacer()
                Text(purchaseDate, format: .dateTime.day().month(.twoDigits).year())
            }
            .font(.caption)
            Divider()
            VStack(alignment: .leading, spacing: 4) {
                HStack(alignment: .top) {
                    Text(verbatim: "\(spec.quantity) × \(spec.name.text(in: language))")
                    Spacer()
                    Text(total, format: .currency(code: currencyCode))
                }
                if let brand = spec.brand {
                    Text(verbatim: brand)
                        .foregroundStyle(.gray)
                }
                if !spec.serial.isEmpty {
                    Text(verbatim: "S/N \(spec.serial)")
                        .foregroundStyle(.gray)
                }
            }
            .font(.caption)
            Divider()
            HStack {
                Text(verbatim: SampleText("Total", "Summe").text(in: language)).bold()
                Spacer()
                Text(total, format: .currency(code: currencyCode)).bold()
            }
            .font(.callout)
            Text(verbatim: SampleText("Including VAT", "Inklusive Mehrwertsteuer").text(in: language))
                .font(.caption2)
                .foregroundStyle(.gray)
            Spacer()
            Text(verbatim: SampleText(
                "Sample receipt created by Inventory App – not a real purchase.",
                "Beispielbeleg der Inventory App – kein echter Kauf."
            ).text(in: language))
            .font(.caption2)
            .foregroundStyle(.gray)
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
        }
        .foregroundStyle(.black)
        .padding(24)
        .frame(width: Self.size.width, height: Self.size.height, alignment: .topLeading)
        .background(.white)
        .environment(\.colorScheme, .light)
    }
}
