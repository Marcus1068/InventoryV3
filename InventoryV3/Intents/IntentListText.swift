//
//  IntentListText.swift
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

/// Item names joined for a spoken answer, such as "Drill, Lamp and 3 more".
nonisolated enum IntentListText {
    /// How many names an answer reads out before "and N more".
    static let spokenLimit = 5

    static func names(of items: [ItemEntity]) -> String {
        list(items.map(\.name))
    }

    /// "Drill (Anna), Ladder (Ben)".
    static func lent(_ items: [ItemEntity]) -> String {
        list(items.map { String(localized: "\($0.name) (\($0.lentTo))") })
    }

    static func list(_ names: [String]) -> String {
        guard names.count > spokenLimit else {
            return names.formatted(.list(type: .and))
        }
        let shown = names.prefix(spokenLimit).joined(separator: ", ")
        let more = names.count - spokenLimit
        return String(localized: "\(shown) and \(more) more")
    }
}
