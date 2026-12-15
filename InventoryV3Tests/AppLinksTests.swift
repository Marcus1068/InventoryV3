//
//  AppLinksTests.swift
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
import Testing
@testable import InventoryV3

@Suite("App links")
struct AppLinksTests {
    @Test("German gets the German support page")
    func german() {
        #expect(AppLinks.support(forLanguage: "de") == AppLinks.germanSupport)
        #expect(AppLinks.support(forLanguage: "de-AT") == AppLinks.germanSupport)
    }

    @Test("Every other language gets the English support page")
    func english() {
        #expect(AppLinks.support(forLanguage: "en") == AppLinks.englishSupport)
        #expect(AppLinks.support(forLanguage: "fr") == AppLinks.englishSupport)
        #expect(AppLinks.support(forLanguage: nil) == AppLinks.englishSupport)
    }
}
