//
//  SymbolCatalog.swift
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

/// The symbols offered for rooms, brands and categories, by group, and how to search them.
nonisolated enum SymbolCatalog {
    /// Most symbols the "Already Used" row shows.
    static let usedLimit = 12

    /// Every symbol name in the catalog, once.
    static var allNames: Set<String> {
        Set(entries.values.flatMap { $0.map(\.name) })
    }

    /// The groups for `context`, in its order, with only the symbols that match `query`.
    /// An empty query keeps every symbol; groups without a match are left out.
    /// Symbols newer than this system are left out, as `isAvailable` decides.
    static func groups(
        for context: SymbolPickerContext,
        matching query: String,
        isAvailable: (SymbolEntry) -> Bool = { $0.isAvailable }
    ) -> [(group: SymbolGroup, entries: [SymbolEntry])] {
        let query = query.trimmingCharacters(in: .whitespaces)
        return context.groupOrder.compactMap { group in
            let found = group.entries.filter { entry in
                isAvailable(entry) && (query.isEmpty || matches(entry, in: group, query: query))
            }
            return found.isEmpty ? nil : (group, found)
        }
    }

    /// Whether `entry` matches `query` by its name, its keywords or its group.
    static func matches(_ entry: SymbolEntry, in group: SymbolGroup, query: String) -> Bool {
        [entry.nameWords, entry.keywords, group.searchTerms, String(localized: group.title)]
            .contains { $0.localizedStandardContains(query) }
    }

    /// The symbols in `symbols` that occur most often, most used first, at most `limit`.
    /// Ties keep the order in which the symbols first appear.
    static func mostUsed(_ symbols: [String], limit: Int = usedLimit) -> [String] {
        var counts: [String: Int] = [:]
        var order: [String] = []
        for symbol in symbols where !symbol.isEmpty {
            if counts[symbol] == nil { order.append(symbol) }
            counts[symbol, default: 0] += 1
        }
        return Array(order.enumerated()
            .sorted { lhs, rhs in
                let left = counts[lhs.element] ?? 0
                let right = counts[rhs.element] ?? 0
                return left == right ? lhs.offset < rhs.offset : left > right
            }
            .map(\.element)
            .prefix(limit))
    }
}
