//
//  StorageSection.swift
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

import SwiftData
import SwiftUI

/// How much space photos and documents take, with a way to make them smaller.
struct StorageSection: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [InventoryItem]
    @Query private var rooms: [Room]
    @Query private var owners: [Owner]

    @State private var optimizer = StorageOptimizer()

    var body: some View {
        let usage = StorageUsage(items: items, rooms: rooms, owners: owners)
        Section {
            LabeledContent("Photos") {
                Text("^[\(usage.photoCount) photo](inflect: true) · \(size(usage.photoBytes))")
            }
            LabeledContent("Documents") {
                Text("^[\(usage.documentCount) document](inflect: true) · \(size(usage.documentBytes))")
            }
            if optimizer.isRunning {
                ProgressView("Optimizing…", value: optimizer.progress)
            } else {
                Button("Optimize Storage", systemImage: "arrow.down.right.and.arrow.up.left") {
                    Task {
                        await optimizer.optimize(context: modelContext)
                    }
                }
                .disabled(usage.totalBytes == 0)
            }
        } header: {
            Text("Storage")
        } footer: {
            if let saved = optimizer.savedBytes {
                Text(saved > 0 ? "Saved \(size(saved))." : "Everything is already as small as it gets.")
            } else {
                Text("""
                    Scales photos to 800 pixels and stores scanned PDF documents at 150 dpi. Documents \
                    with text stay as they are. Less to keep in iCloud, and faster syncing.
                    """)
            }
        }
    }

    private func size(_ bytes: Int) -> String {
        Int64(bytes).formatted(.byteCount(style: .file))
    }
}
