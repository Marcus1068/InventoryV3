//
//  AppLinks.swift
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

/// Web pages the app links to.
enum AppLinks {
    // Literal URLs; a typo would show at once in the Help menu.
    // swiftlint:disable force_unwrapping
    static let website = URL(string: "https://marcus1068.github.io/InventoryV3/")!
    static let privacyPolicy = URL(string: "https://marcus1068.github.io/InventoryV3/#privacy")!
    static let englishSupport = URL(string: "https://marcus1068.github.io/InventoryV3/support.html")!
    static let germanSupport = URL(string: "https://marcus1068.github.io/InventoryV3/support-de.html")!
    // swiftlint:enable force_unwrapping

    /// The support page in the language the app is shown in.
    static var support: URL { support(forLanguage: Bundle.main.preferredLocalizations.first) }

    /// The German support page for German, the English one for every other language.
    static func support(forLanguage languageCode: String?) -> URL {
        languageCode?.hasPrefix("de") == true ? germanSupport : englishSupport
    }
}
