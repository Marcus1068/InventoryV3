//
//  OwnerInfoStrip.swift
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

/// The name and address from Settings > Profile, under the report title.
struct OwnerInfoStrip: View {
    let name: String
    let address: String

    var body: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 3) {
                if !name.isEmpty {
                    Text(name)
                        .bold()
                        .font(.subheadline)
                        .foregroundStyle(Color(red: 0.10, green: 0.10, blue: 0.25))
                }
                if !address.isEmpty {
                    Text(address)
                        .font(.caption)
                        .foregroundStyle(Color(red: 0.35, green: 0.35, blue: 0.45))
                        .lineLimit(4)
                }
            }
            Spacer()
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(ReportStyle.stripe)
        .overlay(alignment: .bottom) {
            Divider()
        }
    }
}
