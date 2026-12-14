//
//  ImageFingerprintTests.swift
//  InventoryV3Tests
//
//  Created by Marcus Deuß on 14.12.26.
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

@Suite("Image fingerprint")
struct ImageFingerprintTests {

    @Test("Equal content gives equal keys")
    func equalContent() {
        let data = Data((0..<100_000).map { UInt8($0 % 251) })
        #expect(ImageFingerprint.key(for: data) == ImageFingerprint.key(for: Data(data)))
    }

    @Test("A different length gives a different key")
    func differentLength() {
        let data = Data(repeating: 7, count: 1000)
        #expect(ImageFingerprint.key(for: data) != ImageFingerprint.key(for: data.dropLast()))
    }

    @Test("Same length but different content gives a different key, even with an identical header")
    func differentContent() {
        let header = Data(repeating: 0xFF, count: 600)
        let first = header + Data((0..<200_000).map { UInt8($0 % 13) })
        let second = header + Data((0..<200_000).map { UInt8($0 % 17) })
        #expect(first.count == second.count)
        #expect(ImageFingerprint.key(for: first) != ImageFingerprint.key(for: second))
    }

    @Test("A change in the last byte is detected")
    func lastByte() {
        var data = Data(repeating: 1, count: 50_000)
        let before = ImageFingerprint.key(for: data)
        data[data.count - 1] = 2
        #expect(ImageFingerprint.key(for: data) != before)
    }

    @Test("Empty data has a key")
    func empty() {
        #expect(ImageFingerprint.key(for: Data()) == ImageFingerprint.key(for: Data()))
    }
}
