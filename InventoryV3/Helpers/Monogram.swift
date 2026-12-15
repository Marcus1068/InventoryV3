//
//  Monogram.swift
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

/// Initials for a person's name, drawn on an owner card that has no picture.
enum Monogram {
    /// The upper-cased first letters of the first and last word, e.g. "AS" for "Anna Maria Schmidt".
    /// Hyphenated names count as one word ("Jean-Luc Picard" gives "JP"). Empty for a blank name.
    static func initials(for name: String) -> String {
        let words = name.split(whereSeparator: \.isWhitespace)
        let picked = words.count > 1 ? [words[0], words[words.count - 1]] : words
        return picked.compactMap(\.first).map { String($0).uppercased() }.joined()
    }
}
