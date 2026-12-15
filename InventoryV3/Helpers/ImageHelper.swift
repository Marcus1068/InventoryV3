//
//  ImageHelper.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 09.03.26.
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

import UIKit

enum ImageHelper {
    /// The longest side of further photos: larger than the main photo, so a type plate or an
    /// invoice stays readable.
    static let attachmentDimension: CGFloat = 1600

    /// Scales the longest side to ≤ maxDimension pixels and returns JPEG data.
    static func downscaled(_ image: UIImage, maxDimension: CGFloat = 800) -> Data? {
        let size = image.size
        let longestSide = max(size.width, size.height)
        guard longestSide > maxDimension else {
            return image.jpegData(compressionQuality: 0.8)
        }

        let scale = maxDimension / longestSide
        let newSize = CGSize(width: size.width * scale, height: size.height * scale)

        // Scale 1: one point is one pixel. The default format uses the screen scale, which made
        // a "800 px" photo 2400 px wide on a 3x iPhone.
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        format.opaque = true
        let renderer = UIGraphicsImageRenderer(size: newSize, format: format)
        let scaled = renderer.image { _ in
            image.draw(in: CGRect(origin: .zero, size: newSize))
        }
        return scaled.jpegData(compressionQuality: 0.8)
    }
}
