//
//  DataManagementSection.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 14.12.26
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

import SwiftData
import SwiftUI
import TipKit

/// Loading sample data and deleting all data, with their confirmations and results.
struct DataManagementSection: View {
    @Environment(\.modelContext) private var modelContext
    @State private var showSampleDataConfirmation = false
    @State private var showSampleDataSuccess = false
    @State private var showNothingAdded = false
    @State private var sampleDataResult: SampleDataResult?
    @State private var showDeleteAllConfirmation = false

    var body: some View {
        Section {
            Button("Load Sample Data", systemImage: "wand.and.sparkles") {
                showSampleDataConfirmation = true
            }
            .confirmationDialog(
                "Load Sample Data",
                isPresented: $showSampleDataConfirmation
            ) {
                Button("Load Sample Data") {
                    let result = SampleDataGenerator.generate(in: modelContext)
                    modelContext.discardUndoHistory()
                    SampleDataTip().invalidate(reason: .actionPerformed)
                    sampleDataResult = result
                    if result.nothingAdded {
                        showNothingAdded = true
                    } else {
                        showSampleDataSuccess = true
                    }
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("""
                    This will add sample rooms, brands, categories, owners, and \
                    ^[\(SampleDataCatalog.items.count) inventory item](inflect: true) to your existing data.
                    """)
            }

            Button("Delete All Data", systemImage: "trash", role: .destructive) {
                showDeleteAllConfirmation = true
            }
            .foregroundStyle(.red)
            .confirmationDialog(
                "Delete All Data",
                isPresented: $showDeleteAllConfirmation
            ) {
                Button("Delete All Data", role: .destructive) {
                    try? modelContext.delete(model: InventoryItem.self)
                    try? modelContext.delete(model: Room.self)
                    try? modelContext.delete(model: Brand.self)
                    try? modelContext.delete(model: ItemCategory.self)
                    try? modelContext.delete(model: Owner.self)
                    modelContext.discardUndoHistory()
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("""
                    This will permanently delete all inventory items, rooms, brands, categories, and owners. \
                    This cannot be undone.
                    """)
            }
        } header: {
            Text("Data")
        }
        .alert("Sample Data Loaded", isPresented: $showSampleDataSuccess) {
            Button("OK") {}
        } message: {
            if let result = sampleDataResult {
                if result.itemsSkipped > 0 {
                    // No "was"/"were" inserted from code: that cannot be translated. The skipped
                    // count gets its own sentence so the catalog can inflect it per language.
                    Text("""
                        Added ^[\(result.itemsInserted) item](inflect: true). \
                        Skipped ^[\(result.itemsSkipped) existing item](inflect: true).
                        """)
                } else {
                    Text("""
                        Added ^[\(result.itemsInserted) item](inflect: true) with rooms, brands, categories, and \
                        owners.
                        """)
                }
            }
        }
        .alert("Nothing Added", isPresented: $showNothingAdded) {
            Button("OK") {}
        } message: {
            Text("All sample data already exists in your inventory. No duplicates were inserted.")
        }
    }
}
