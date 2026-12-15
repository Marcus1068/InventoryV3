//
//  BackupFileHandling.swift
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

import SwiftData
import SwiftUI

/// The exporter and importer for backups and the confirmation before a restore. Kept apart from
/// the CSV ones, as a view takes only one exporter and one importer.
struct BackupFileHandling: ViewModifier {
    @Bindable var viewModel: BackupViewModel
    @Binding var showingExporter: Bool
    @Binding var showingImporter: Bool

    @Environment(\.modelContext) private var modelContext

    func body(content: Content) -> some View {
        content
            .background {
                Color.clear
                    .fileExporter(
                        isPresented: $showingExporter,
                        document: viewModel.document,
                        contentType: .inventoryBackup,
                        defaultFilename: BackupViewModel.fileName()
                    ) { _ in
                        viewModel.document = nil
                    }
            }
            .background {
                Color.clear
                    .fileImporter(isPresented: $showingImporter, allowedContentTypes: [.inventoryBackup]) { result in
                        guard case .success(let url) = result else { return }
                        Task { await viewModel.read(from: url) }
                    }
            }
            .alert(
                "Replace Your Inventory?",
                isPresented: Binding(
                    get: { viewModel.pendingRestore != nil },
                    set: { if !$0 { viewModel.pendingRestore = nil } }
                ),
                presenting: viewModel.pendingRestore
            ) { _ in
                Button("Replace", role: .destructive) {
                    viewModel.confirmRestore(context: modelContext)
                }
                Button("Cancel", role: .cancel) {}
            } message: { backup in
                Text("""
                    The backup from \(backup.created.formatted(date: .long, time: .shortened)) holds \
                    ^[\(backup.items.count) item](inflect: true). It replaces every item, room, brand, category \
                    and owner — on all devices that share this iCloud account. This cannot be undone.
                    """)
            }
    }
}
