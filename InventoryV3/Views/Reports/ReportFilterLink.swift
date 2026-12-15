//
//  ReportFilterLink.swift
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

import SwiftData
import SwiftUI

/// A row that shows which rooms, owners or categories a report includes, and opens the list
/// to change them.
struct ReportFilterLink<Model: ManagedCollection>: View {
    let title: LocalizedStringResource
    let models: [Model]
    @Binding var selection: Set<PersistentIdentifier>

    var body: some View {
        NavigationLink {
            ReportFilterList(title: title, models: models, selection: $selection)
        } label: {
            LabeledContent {
                Text(summary)
            } label: {
                Text(title)
            }
        }
    }

    /// "All", the one name chosen, or how many are chosen.
    private var summary: String {
        let chosen = models.filter { selection.contains($0.persistentModelID) }
        switch chosen.count {
        case 0: return String(localized: "All")
        case 1: return chosen[0].name
        default: return String(localized: "\(chosen.count) selected")
        }
    }
}
