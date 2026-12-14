//
//  ImageFingerprint.swift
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

import Foundation

/// A cheap content key for image data, used to cache decoded thumbnails.
///
/// Combines the byte count with an FNV-1a hash over up to `sampleCount` bytes spread evenly across the
/// whole buffer, so the cost stays constant for large photos. `Data.hashValue` is unsuitable: it is
/// seeded per launch and JPEG files share nearly identical headers.
enum ImageFingerprint {
    static let sampleCount = 4096

    static func key(for data: Data) -> String {
        let count = data.count
        var hash: UInt64 = 0xcbf2_9ce4_8422_2325
        if count > 0 {
            let step = max(1, count / sampleCount)
            data.withUnsafeBytes { bytes in
                var index = 0
                while index < count {
                    hash = (hash ^ UInt64(bytes[index])) &* 0x0000_0100_0000_01b3
                    index += step
                }
                // Always include the last byte, which the stride may skip.
                hash = (hash ^ UInt64(bytes[count - 1])) &* 0x0000_0100_0000_01b3
            }
        }
        return "\(count)-\(String(hash, radix: 16))"
    }
}
