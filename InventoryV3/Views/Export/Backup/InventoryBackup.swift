//
//  InventoryBackup.swift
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

/// Everything in the inventory, as one file: items with their photos, receipts and
/// attachments, and the rooms, brands, categories and owners. Stored as a binary property
/// list, so photos and documents are kept as they are rather than as text.
nonisolated struct InventoryBackup: Codable, Sendable, Equatable {
    /// The version of this format. Raised when a change would make older apps misread a file.
    static let currentFormat = 1

    var format: Int
    var created: Date
    /// The app version that wrote the file, for support.
    var appVersion: String
    var rooms: [BackupCollection]
    var brands: [BackupCollection]
    var categories: [BackupCollection]
    var owners: [BackupCollection]
    var items: [BackupItem]

    /// The file contents.
    func encoded() throws -> Data {
        let encoder = PropertyListEncoder()
        encoder.outputFormat = .binary
        return try encoder.encode(self)
    }

    /// Reads a backup file; throws `BackupError` when it is not one or comes from a newer app.
    static func decode(_ data: Data) throws -> InventoryBackup {
        let backup: InventoryBackup
        do {
            backup = try PropertyListDecoder().decode(InventoryBackup.self, from: data)
        } catch {
            throw BackupError.unreadable
        }
        guard backup.format <= currentFormat else { throw BackupError.newerFormat }
        return backup
    }
}
