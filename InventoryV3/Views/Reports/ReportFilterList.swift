//
//  ReportFilterList.swift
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

/// Pick the rooms, owners or categories a report includes. Choosing none includes all.
struct ReportFilterList<Model: ManagedCollection>: View {
    let title: LocalizedStringResource
    let models: [Model]
    @Binding var selection: Set<PersistentIdentifier>

    var body: some View {
        List {
            Section {
                Button {
                    selection = []
                } label: {
                    ReportFilterRow(title: Text("All"), symbolName: "square.stack", isSelected: selection.isEmpty)
                }
            }
            Section {
                ForEach(models) { model in
                    let id = model.persistentModelID
                    Button {
                        if selection.contains(id) {
                            selection.remove(id)
                        } else {
                            selection.insert(id)
                        }
                    } label: {
                        ReportFilterRow(
                            title: Text(verbatim: model.name),
                            symbolName: model.displaySymbolName,
                            isSelected: selection.contains(id)
                        )
                    }
                }
            }
        }
        .navigationTitle(Text(title))
        .themedBackground()
    }
}
