//
//  SampleText.swift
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

/// A sample text in English and German. Sample data is stored as plain text in the user's
/// inventory, so it is picked once, when the data is created, rather than looked up in the
/// string catalog.
nonisolated struct SampleText: Sendable, Equatable {
    let english: String
    let german: String

    init(_ english: String, _ german: String) {
        self.english = english
        self.german = german
    }

    /// A text that is the same in both languages, such as a brand or a first name.
    init(_ both: String) {
        self.init(both, both)
    }

    func text(in language: SampleLanguage) -> String {
        switch language {
        case .english: english
        case .german: german
        }
    }
}
