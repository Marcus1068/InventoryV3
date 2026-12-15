//
//  PurchaseWarrantySection.swift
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

/// The purchase date and the length of the warranty in the item form.
struct PurchaseWarrantySection: View {
    @Bindable var viewModel: AddEditInventoryViewModel

    var body: some View {
        Section {
            Toggle("Purchase Date Known", isOn: $viewModel.hasPurchaseDate)
            if viewModel.hasPurchaseDate {
                DatePicker(
                    "Purchase Date",
                    selection: $viewModel.purchaseDateSelection,
                    in: ...Date.now,
                    displayedComponents: .date
                )
            }
            VStack(alignment: .leading) {
                Text("Warranty (months)")
                Picker("Warranty", selection: $viewModel.warrantyMonths) {
                    Text("None").tag(0)
                    ForEach([6, 12, 24, 36, 48, 60], id: \.self) { months in
                        Text("\(months)").tag(months)
                    }
                }
                .pickerStyle(.segmented)
                .labelsHidden()
            }
        } header: {
            Text("Purchase and Warranty")
        } footer: {
            Text("The warranty starts on the purchase date, or on the day the item was added if it is unknown.")
        }
    }
}
