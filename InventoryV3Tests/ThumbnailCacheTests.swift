//
//  ThumbnailCacheTests.swift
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

import SwiftUI
import Testing
@testable import InventoryV3

@Suite("Thumbnail cache")
struct ThumbnailCacheTests {
    let cache = ThumbnailCache(countLimit: 10, totalCostLimit: 64 * 1024 * 1024)

    /// A JPEG of `width` × `height` pixels in a solid colour.
    private func jpeg(width: CGFloat, height: CGFloat, color: Color = .red) throws -> Data {
        let renderer = ImageRenderer(content: color.frame(width: width, height: height))
        renderer.scale = 1
        let image = try #require(renderer.uiImage)
        return try #require(image.jpegData(compressionQuality: 0.8))
    }

    @Test("Large photos are downsampled to at most 600 px, keeping the aspect ratio")
    func downsamples() async throws {
        let data = try jpeg(width: 1200, height: 900)
        let image = try #require(await cache.thumbnail(for: data))
        let cgImage = try #require(image.cgImage)

        #expect(cgImage.width == ThumbnailCache.maxPixelSize)
        #expect(cgImage.height == 450)
    }

    @Test("Small photos keep their size")
    func smallPhotos() async throws {
        let data = try jpeg(width: 200, height: 100)
        let cgImage = try #require(await cache.thumbnail(for: data)?.cgImage)
        #expect(cgImage.width == 200)
        #expect(cgImage.height == 100)
    }

    @Test("A decoded thumbnail is served from the cache afterwards")
    func cachesResult() async throws {
        let data = try jpeg(width: 800, height: 800)
        let key = ImageFingerprint.key(for: data)
        #expect(cache.cachedThumbnail(forKey: key) == nil)

        let first = try #require(await cache.thumbnail(for: data))
        #expect(cache.cachedThumbnail(forKey: key) === first)
        #expect(await cache.thumbnail(for: data) === first)
    }

    @Test("Different photos get different thumbnails")
    func separateEntries() async throws {
        let red = try #require(await cache.thumbnail(for: try jpeg(width: 300, height: 300, color: .red)))
        let blue = try #require(await cache.thumbnail(for: try jpeg(width: 300, height: 300, color: .blue)))
        #expect(red !== blue)
    }

    @Test("Data that is not an image yields nil and is not cached")
    func invalidData() async {
        let data = Data("not an image".utf8)
        #expect(await cache.thumbnail(for: data) == nil)
        #expect(cache.cachedThumbnail(forKey: ImageFingerprint.key(for: data)) == nil)
    }

    @Test("removeAll empties the cache")
    func removeAll() async throws {
        let data = try jpeg(width: 100, height: 100)
        _ = await cache.thumbnail(for: data)
        cache.removeAll()
        #expect(cache.cachedThumbnail(forKey: ImageFingerprint.key(for: data)) == nil)
    }
}
