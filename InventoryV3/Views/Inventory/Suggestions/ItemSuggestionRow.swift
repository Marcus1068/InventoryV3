//
//  ItemSuggestionRow.swift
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

/// "Suggest Room, Brand and Category": asks the on-device model and fills in what is still
/// empty. Shown only where Apple Intelligence is available.
struct ItemSuggestionRow: View {
    @Bindable var viewModel: AddEditInventoryViewModel
    let rooms: [Room]
    let brands: [Brand]
    let categories: [ItemCategory]

    @State private var isSuggesting = false
    @State private var outcome: LocalizedStringResource?

    var body: some View {
        VStack(alignment: .leading) {
            Button(action: suggest) {
                HStack {
                    Label("Suggest Room, Brand and Category", systemImage: "sparkles")
                    if isSuggesting {
                        Spacer()
                        ProgressView()
                    }
                }
            }
            .disabled(isSuggesting || !viewModel.canSuggestClassification)
            if let outcome {
                Text(outcome)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .onChange(of: viewModel.name) { outcome = nil }
    }

    private func suggest() {
        isSuggesting = true
        outcome = nil
        let name = viewModel.name
        let remark = viewModel.remark
        let roomNames = rooms.map(\.name)
        let brandNames = brands.map(\.name)
        let categoryNames = categories.map(\.name)
        Task {
            defer { isSuggesting = false }
            do {
                let suggestion = try await ItemSuggester.suggest(
                    name: name,
                    remark: remark,
                    roomNames: roomNames,
                    brandNames: brandNames,
                    categoryNames: categoryNames
                )
                let filled = withAnimation {
                    viewModel.apply(suggestion, rooms: rooms, brands: brands, categories: categories)
                }
                outcome = filled == 0
                    ? "Nothing fitting found. Pick it yourself or add a new one."
                    : "Filled in by Apple Intelligence on this device. Check it before saving."
            } catch {
                outcome = "No suggestion right now. Try again later."
            }
        }
    }
}
