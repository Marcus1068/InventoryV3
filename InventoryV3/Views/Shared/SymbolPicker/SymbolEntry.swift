//
//  SymbolEntry.swift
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

/// One symbol in the symbol picker, with words to find it by.
nonisolated struct SymbolEntry: Hashable, Sendable {
    /// The SF Symbols name.
    let name: String
    /// Extra search words, in German and English, beyond the words in the name.
    let keywords: String
    /// The release that added the symbol, if it is newer than the deployment target.
    let since: SymbolRelease?

    init(_ name: String, _ keywords: String = "", since: SymbolRelease? = nil) {
        self.name = name
        self.keywords = keywords
        self.since = since
    }

    /// Whether this device can draw the symbol.
    var isAvailable: Bool { since?.isAvailable ?? true }

    /// The words of the symbol name, such as "cup and saucer" for "cup.and.saucer".
    var nameWords: String { name.replacing(".", with: " ") }
}
