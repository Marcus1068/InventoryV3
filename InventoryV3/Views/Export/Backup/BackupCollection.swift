//
//  BackupCollection.swift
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

/// A room, brand, category or owner in a backup. Items refer to it by its position.
nonisolated struct BackupCollection: Codable, Sendable, Equatable {
    var name: String
    /// The symbol of a room, brand or category; `nil` for an owner.
    var symbol: String?
    var symbolColor: String?
    /// A room's photo or an owner's picture.
    var imageData: Data?
}
