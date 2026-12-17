//
//  ReportPrintButton.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 16.12.26.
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

/// Prints a report straight away, without the preview: makes its PDF and opens the print
/// dialog. Shows progress while the pages are made.
struct ReportPrintButton<Content: View>: View {
    let document: ReportDocument<Content>

    @State private var isPrinting = false

    var body: some View {
        Button {
            Task { await printReport() }
        } label: {
            Label {
                Text("Print…")
            } icon: {
                if isPrinting {
                    ProgressView()
                } else {
                    Image(systemName: "printer")
                }
            }
        }
        .disabled(isPrinting || !DocumentPrinter.isAvailable)
        .help(Text("Print the report without a preview"))
    }

    private func printReport() async {
        isPrinting = true
        defer { isPrinting = false }
        // Lets the progress appear before the pages are rendered on the main actor.
        try? await Task.sleep(for: .milliseconds(50))
        document.printReport()
    }
}
