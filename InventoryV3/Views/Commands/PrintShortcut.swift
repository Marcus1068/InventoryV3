//
//  PrintShortcut.swift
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

/// Which print command gets ⌘P: the report on screen, else the selected item's data sheet,
/// else the inventory report. The inventory report moves to ⇧⌘P when another one has ⌘P.
nonisolated enum PrintShortcut: Equatable, Sendable {
    case report
    case dataSheet
    case inventoryReport

    static func target(hasReport: Bool, hasSelectedItem: Bool) -> Self {
        if hasReport { return .report }
        if hasSelectedItem { return .dataSheet }
        return .inventoryReport
    }
}
