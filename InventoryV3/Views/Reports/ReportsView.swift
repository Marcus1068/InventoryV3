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

import SwiftUI

struct ReportsView: View {
    @State private var showingReport = false
    /// The menu bar's link to this window.
    @Environment(WindowCommandCenter.self) private var commands: WindowCommandCenter?

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Button {
                        showingReport = true
                    } label: {
                        HStack(spacing: 16) {
                            Image(systemName: "doc.richtext.fill")
                                .font(.title2)
                                .foregroundStyle(.white)
                                .frame(width: 48, height: 48)
                                .background(
                                    LinearGradient(
                                        colors: [
                                            Color(red: 0.22, green: 0.10, blue: 0.60),
                                            Color(red: 0.05, green: 0.32, blue: 0.78)
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .clipShape(.rect(cornerRadius: 12))

                            VStack(alignment: .leading, spacing: 2) {
                                Text("Inventory Report")
                                    .bold()
                                Text("Full list with photos, prices and warranty")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundStyle(.tertiary)
                                .font(.caption)
                        }
                        .padding(.vertical, 4)
                    }
                    .buttonStyle(.plain)
                }
            }
            .navigationTitle("Reports")
            .themedBackground()
            .sheet(isPresented: $showingReport) {
                InventoryReportView()
                    .presentationSizing(.page)
            }
        }
        .onAppear(perform: handlePendingCommand)
        .onChange(of: commands?.pendingCommand) { handlePendingCommand() }
    }

    /// Inventory Report… from the File menu.
    private func handlePendingCommand() {
        if commands?.take(where: { $0 == .showReport }) != nil {
            showingReport = true
        }
    }
}

#Preview {
    ReportsView()
}
