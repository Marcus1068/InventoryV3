//
//  InventoryItemsTransfer.swift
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

import CoreTransferable
import UniformTypeIdentifiers

extension UTType {
    /// Inventory items dragged within the app, declared in Info.plist.
    nonisolated static let inventoryItems = UTType(exportedAs: "de.marcus-deuss.InventoryV3.items")
}

/// One or more inventory items being dragged: onto a room in the sidebar to move them there,
/// or into another app, which receives their names as text.
struct InventoryItemsTransfer: Codable, Transferable, Equatable {
    let itemIDs: [InventoryItem.ID]
    let names: [String]

    init(_ items: [InventoryItem]) {
        itemIDs = items.map(\.id)
        names = items.map(\.name)
    }

    static var transferRepresentation: some TransferRepresentation {
        CodableRepresentation(contentType: .inventoryItems)
        ProxyRepresentation { transfer in
            transfer.names.joined(separator: "\n")
        }
    }
}
