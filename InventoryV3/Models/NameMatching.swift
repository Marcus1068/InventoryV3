//
//  NameMatching.swift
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

import Foundation

/// The single rule for when two names of rooms, brands, categories or owners count as the same:
/// surrounding whitespace and letter case are ignored. Used by the Manage screens and the CSV import.
enum NameMatching {

    /// The comparison key for a name: trimmed and lowercased.
    static func key(for name: String) -> String {
        name.trimmingCharacters(in: .whitespaces).lowercased()
    }

    /// The name as it should be stored: without surrounding whitespace.
    static func cleaned(_ name: String) -> String {
        name.trimmingCharacters(in: .whitespaces)
    }

    /// Whether `name` is already used by another model than `current` (the one being edited, if any).
    /// An empty name is never a duplicate.
    static func isDuplicate<Model: NamedModel>(
        _ name: String,
        among existing: [Model],
        excluding current: Model?
    ) -> Bool {
        let key = key(for: name)
        guard !key.isEmpty else { return false }
        return existing.contains { $0 !== current && Self.key(for: $0.name) == key }
    }

    /// Whether `name` can be saved: it is not empty and not a duplicate.
    static func canSave<Model: NamedModel>(
        _ name: String,
        among existing: [Model],
        excluding current: Model?
    ) -> Bool {
        !key(for: name).isEmpty && !isDuplicate(name, among: existing, excluding: current)
    }
}
