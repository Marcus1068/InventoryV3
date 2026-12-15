//
//  SymbolRelease.swift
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

import Foundation

/// The system release that added a symbol newer than the app's deployment target (iOS 26.2).
/// Mac Catalyst uses the same numbers, so macOS 27.3 counts as 27.3.
nonisolated enum SymbolRelease: Sendable {
    case v27
    case v27x2
    case v27x3

    /// Whether this device runs the release, so it can draw the symbol.
    var isAvailable: Bool {
        switch self {
        case .v27:
            if #available(iOS 27.0, *) { return true }
        case .v27x2:
            if #available(iOS 27.2, *) { return true }
        case .v27x3:
            if #available(iOS 27.3, *) { return true }
        }
        return false
    }
}
