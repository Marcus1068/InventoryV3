//
//  SerialNumberText.swift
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

/// Turns scanned text into a serial number: the label in front ("S/N:", "Serial No.",
/// "Seriennummer") and surrounding punctuation are dropped.
nonisolated enum SerialNumberText {
    /// Labels found in front of serial numbers, longest first so "serial number" wins over "serial".
    static let labels = [
        "serial number", "serial no.", "serial no", "ser. no.", "serial", "seriennummer",
        "serien-nr.", "serien-nr", "s/n", "s.n.", "sn", "nr.", "no."
    ]

    static func cleaned(_ scanned: String) -> String {
        var text = scanned.trimmingCharacters(in: .whitespacesAndNewlines)
        let lowered = text.lowercased()
        if let label = labels.first(where: { lowered.hasPrefix($0) }) {
            let rest = text.dropFirst(label.count)
            // Only a label when something like ":" or a space follows, so "SN7EFGH" stays whole.
            if rest.first.map({ $0 == ":" || $0 == "#" || $0 == "." || $0.isWhitespace }) ?? false {
                text = String(rest)
            }
        }
        let separators = CharacterSet.whitespacesAndNewlines.union(CharacterSet(charactersIn: ":#.-–"))
        return text.trimmingCharacters(in: separators)
    }
}
