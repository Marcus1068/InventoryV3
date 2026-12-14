//
//  ThumbnailCache.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 14.12.26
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

import ImageIO
import UIKit

/// Decoded, downsampled item photos, so scrolling the inventory does not decode the same JPEG again
/// on every redraw. Decoding happens off the main actor; `NSCache` evicts entries under memory pressure.
final class ThumbnailCache {
    static let shared = ThumbnailCache()

    /// Longest side of a thumbnail in pixels: enough for the widest card at 3× and the row thumbnail.
    static let maxPixelSize = 600

    private let cache = NSCache<NSString, UIImage>()

    init(countLimit: Int = 400, totalCostLimit: Int = 64 * 1024 * 1024) {
        cache.countLimit = countLimit
        cache.totalCostLimit = totalCostLimit
    }

    /// The cached thumbnail for the image with fingerprint `key`, if decoded before. Never decodes.
    func cachedThumbnail(forKey key: String) -> UIImage? {
        cache.object(forKey: key as NSString)
    }

    /// The thumbnail for `data`, decoding and caching it on first use. `nil` if `data` is not an image.
    /// Pass `key` when the caller already computed `ImageFingerprint.key(for: data)`.
    func thumbnail(for data: Data, key: String? = nil) async -> UIImage? {
        let key = key ?? ImageFingerprint.key(for: data)
        if let cached = cachedThumbnail(forKey: key) {
            return cached
        }
        guard let image = await Self.decode(data, maxPixelSize: Self.maxPixelSize) else { return nil }
        cache.setObject(image, forKey: key as NSString, cost: Self.memoryCost(of: image))
        return image
    }

    /// Removes every cached thumbnail.
    func removeAll() {
        cache.removeAllObjects()
    }

    /// Downsamples with ImageIO, which never decodes the full-size bitmap and honours EXIF orientation.
    @concurrent
    nonisolated static func decode(_ data: Data, maxPixelSize: Int) async -> UIImage? {
        let sourceOptions = [kCGImageSourceShouldCache: false] as CFDictionary
        guard let source = CGImageSourceCreateWithData(data as CFData, sourceOptions) else { return nil }
        let thumbnailOptions = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceShouldCacheImmediately: true,
            kCGImageSourceThumbnailMaxPixelSize: maxPixelSize
        ] as CFDictionary
        guard let cgImage = CGImageSourceCreateThumbnailAtIndex(source, 0, thumbnailOptions) else { return nil }
        return UIImage(cgImage: cgImage)
    }

    private static func memoryCost(of image: UIImage) -> Int {
        guard let cgImage = image.cgImage else { return 0 }
        return cgImage.bytesPerRow * cgImage.height
    }
}
