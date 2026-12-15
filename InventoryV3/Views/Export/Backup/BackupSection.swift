//
//  BackupSection.swift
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

/// Making and restoring a full backup, on the Export & Import page.
struct BackupSection: View {
    let viewModel: BackupViewModel
    let itemCount: Int
    let onBackup: () -> Void
    let onRestore: () -> Void

    var body: some View {
        Section {
            if viewModel.isWorking {
                HStack {
                    ProgressView()
                    Text("Working…")
                        .foregroundStyle(.secondary)
                }
            } else {
                Button("Back Up Everything…", systemImage: "externaldrive.badge.plus", action: onBackup)
                    .disabled(itemCount == 0)
                Button("Restore from Backup…", systemImage: "clock.arrow.circlepath", action: onRestore)
            }
            if let count = viewModel.restoredItemCount {
                Label("^[\(count) item](inflect: true) restored", systemImage: "checkmark.circle")
                    .foregroundStyle(.green)
            }
            if let error = viewModel.errorMessage {
                Label(error, systemImage: "xmark.circle")
                    .foregroundStyle(.red)
            }
        } header: {
            Label("Backup", systemImage: "externaldrive")
        } footer: {
            Text("""
                One file with every item, photo, receipt and attachment, and all rooms, brands, categories \
                and owners. Keep it somewhere safe, apart from iCloud.
                """)
        }
    }
}
