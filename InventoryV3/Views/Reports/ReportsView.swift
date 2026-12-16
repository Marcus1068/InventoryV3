//
//  ReportsView.swift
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

import SwiftData
import SwiftUI
import TipKit

/// The list of reports. Each opens on a page of its own.
struct ReportsView: View {
    @State private var path: [ReportKind] = []
    /// The menu bar's link to this window.
    @Environment(WindowCommandCenter.self) private var commands: WindowCommandCenter?

    var body: some View {
        NavigationStack(path: $path) {
            List {
                TipView(ReportsTip())
                    .listRowBackground(Color.clear)
                    .listRowInsets(EdgeInsets())
                Section {
                    ForEach(ReportKind.allCases) { kind in
                        NavigationLink(value: kind) {
                            ReportRow(kind: kind)
                        }
                    }
                }
            }
            .navigationTitle("Reports")
            .themedBackground()
            .navigationDestination(for: ReportKind.self) { kind in
                ReportDestination(kind: kind)
            }
            .navigationDestination(for: InventoryItem.self) { item in
                InventoryDetailView(item: item)
            }
        }
        .onAppear(perform: handlePendingCommand)
        .onChange(of: commands?.pendingCommand) { handlePendingCommand() }
    }

    /// Inventory Report… from the File menu.
    private func handlePendingCommand() {
        if commands?.take(where: { $0 == .showReport }) != nil {
            path = [.inventory]
        }
    }
}

#Preview {
    ReportsView()
        .modelContainer(.previewWithSampleData)
}
