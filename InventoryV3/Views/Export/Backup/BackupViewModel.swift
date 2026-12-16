//
//  BackupViewModel.swift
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

import Foundation
import SwiftData

/// Making a backup and restoring one. A restore is read and checked first, then waits in
/// `pendingRestore` until the user confirms that it replaces the inventory.
@Observable
final class BackupViewModel {
    private(set) var isWorking = false
    /// The finished backup file, ready for the exporter.
    var document: BackupDocument?
    /// A backup that was read and is waiting for the user to confirm.
    var pendingRestore: InventoryBackup?
    /// What the last restore did.
    private(set) var restoredItemCount: Int?
    var errorMessage: String?

    /// "Inventory Backup 2026-12-16".
    static func fileName(for date: Date = .now) -> String {
        String(localized: "Inventory Backup \(date.formatted(.iso8601.year().month().day()))")
    }

    func makeBackup(context: ModelContext) async {
        isWorking = true
        errorMessage = nil
        defer { isWorking = false }
        do {
            let backup = try InventoryBackup(context: context)
            document = BackupDocument(data: try await Self.encode(backup))
        } catch {
            errorMessage = String(localized: "The backup could not be made.")
        }
    }

    /// Reads the file at `url`; on success the restore waits for confirmation.
    func read(from url: URL) async {
        isWorking = true
        errorMessage = nil
        restoredItemCount = nil
        defer { isWorking = false }
        let accessed = url.startAccessingSecurityScopedResource()
        defer { if accessed { url.stopAccessingSecurityScopedResource() } }
        do {
            let data = try Data(contentsOf: url)
            pendingRestore = try await Self.decode(data)
        } catch let error as BackupError {
            errorMessage = String(localized: error.message)
        } catch {
            errorMessage = String(localized: "Could not read the file.")
        }
    }

    /// Replaces the inventory with the confirmed backup.
    func confirmRestore(context: ModelContext) {
        guard let backup = pendingRestore else { return }
        pendingRestore = nil
        do {
            try backup.restore(into: context)
            restoredItemCount = backup.items.count
            context.discardUndoHistory()
        } catch {
            context.rollback()
            context.discardUndoHistory()
            errorMessage = String(localized: "The backup could not be restored. Your inventory was not changed.")
        }
    }

    @concurrent
    nonisolated private static func encode(_ backup: InventoryBackup) async throws -> Data {
        try backup.encoded()
    }

    @concurrent
    nonisolated private static func decode(_ data: Data) async throws -> InventoryBackup {
        try InventoryBackup.decode(data)
    }
}
