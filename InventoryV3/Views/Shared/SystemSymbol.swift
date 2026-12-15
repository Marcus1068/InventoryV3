//
//  SystemSymbol.swift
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

import UIKit

/// Checks whether this device can draw a symbol. A room, brand or category may carry a symbol
/// chosen on a newer system and synced here; it is then shown with a fallback instead of nothing.
enum SystemSymbol {
    private static var known: [String: Bool] = [:]

    /// Whether the system has a symbol called `name`.
    static func exists(_ name: String) -> Bool {
        if let cached = known[name] { return cached }
        let exists = UIImage(systemName: name) != nil
        known[name] = exists
        return exists
    }

    /// `name` if the system has it, otherwise `fallback`.
    static func name(_ name: String, fallback: String) -> String {
        exists(name) ? name : fallback
    }
}
