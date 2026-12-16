//
//  SampleTypePlate.swift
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

/// A type plate for a sample item, rendered to an image and added as a further photo. The fixed
/// size describes the bitmap; this view is never shown in the UI, so Dynamic Type does not apply.
struct SampleTypePlate: View {
    static let size = CGSize(width: 320, height: 190)

    let spec: SampleItemSpec
    let language: SampleLanguage

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(verbatim: spec.brand ?? spec.name.text(in: language))
                .font(.title2).bold()
            Text(verbatim: spec.name.text(in: language))
                .font(.subheadline)
            Spacer()
            Grid(alignment: .leading, horizontalSpacing: 12, verticalSpacing: 2) {
                GridRow {
                    Text(verbatim: "S/N")
                    Text(verbatim: spec.serial.isEmpty ? "–" : spec.serial).monospaced()
                }
                GridRow {
                    Text(verbatim: SampleText("Rating", "Nennwerte").text(in: language))
                    Text(verbatim: "230 V ~ 50 Hz")
                }
            }
            .font(.caption)
        }
        .foregroundStyle(Color(white: 0.12))
        .padding(18)
        .frame(width: Self.size.width, height: Self.size.height, alignment: .topLeading)
        .background(Color(white: 0.80).gradient)
        .overlay {
            Rectangle()
                .strokeBorder(Color(white: 0.55), lineWidth: 3)
        }
        .environment(\.colorScheme, .light)
    }
}
