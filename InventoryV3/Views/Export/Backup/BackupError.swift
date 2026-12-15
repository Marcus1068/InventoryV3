//
//  BackupError.swift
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

/// Why a backup could not be read.
nonisolated enum BackupError: Error, Equatable {
    /// Not a backup, or damaged.
    case unreadable
    /// Written by a newer version of the app.
    case newerFormat

    var message: LocalizedStringResource {
        switch self {
        case .unreadable: "The file is not an inventory backup, or it is damaged."
        case .newerFormat: "This backup was made by a newer version of the app. Update the app to restore it."
        }
    }
}
