//
//  ManagedCollection.swift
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
import SwiftData

/// A model that groups inventory items and appears as a card in Manage: rooms, brands,
/// categories and owners.
protocol ManagedCollection: NamedModel {
    var items: [InventoryItem]? { get }
    /// Symbol for the cover when there is no picture.
    var symbolName: String { get }
    /// Symbol drawn when this system lacks the chosen one, e.g. one picked on a newer release.
    static var fallbackSymbolName: String { get }
    /// The picture on the cover, if the model has one.
    var coverImageData: Data? { get }
    /// Letters drawn on the cover instead of the symbol, for models named after people.
    var coverMonogram: String? { get }
    /// The colour chosen for the symbol, a `SymbolColor` raw value; `nil` for the automatic colour.
    var symbolColor: String? { get }
}

extension ManagedCollection {
    var coverImageData: Data? { nil }
    var coverMonogram: String? { nil }
    var symbolColor: String? { nil }
    static var fallbackSymbolName: String { "square.grid.2x2" }
}

extension Room: ManagedCollection {
    var symbolName: String { sfSymbol }
    static var fallbackSymbolName: String { "house" }
    var coverImageData: Data? { photoData }
}

extension Brand: ManagedCollection {
    var symbolName: String { sfSymbol }
    static var fallbackSymbolName: String { "tag" }
}

extension ItemCategory: ManagedCollection {
    var symbolName: String { sfSymbol }
}

extension Owner: ManagedCollection {
    var symbolName: String { "person.fill" }
    var coverImageData: Data? { imageData }
    var coverMonogram: String? {
        let monogram = Monogram.initials(for: name)
        return monogram.isEmpty ? nil : monogram
    }
}
