//
//  ReportDocumentView.swift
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

import SwiftUI

/// A report as a PDF: its pages, with Print and Share.
struct ReportDocumentView<Content: View>: View {
    let document: ReportDocument<Content>

    @Environment(\.dismiss) private var dismiss
    @Environment(\.colorScheme) private var colorScheme
    @AppStorage("ownerName") private var ownerName = ""
    @AppStorage("ownerAddress") private var ownerAddress = ""

    @State private var pdfURL: URL?
    @State private var isGenerating = false

    var body: some View {
        NavigationStack {
            ScrollView {
                if let pdfURL {
                    ReportPDFPages(url: pdfURL)
                } else {
                    ProgressView("Creating Report…")
                        .padding(.top, 80)
                }
                if !document.attachments.isEmpty {
                    Label(
                        "^[\(document.attachments.count) document](inflect: true) appended",
                        systemImage: "paperclip"
                    )
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .padding(.bottom)
                }
            }
            .background(ReportStyle.desk(for: colorScheme))
            .navigationTitle(Text(document.title))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    if isGenerating {
                        ProgressView()
                    } else if let pdfURL {
                        ShareLink(
                            item: pdfURL,
                            preview: SharePreview(Text(document.title), image: Image(systemName: "doc.richtext.fill"))
                        ) {
                            Label("Share PDF", systemImage: "square.and.arrow.up")
                                .labelStyle(.iconOnly)
                        }
                    }
                    Button("Done") { dismiss() }
                }
                if let pdfURL, !isGenerating {
                    // The main action of the preview, labelled so it is easy to find.
                    ToolbarItem(placement: .primaryAction) {
                        Button("Print…", systemImage: "printer") {
                            DocumentPrinter.printPDF(at: pdfURL, jobName: String(localized: document.title))
                        }
                        .labelStyle(.titleAndIcon)
                        .buttonStyle(.glassProminent)
                        .keyboardShortcut("p")
                    }
                }
            }
            .task {
                await buildPDF()
            }
        }
    }

    private func buildPDF() async {
        isGenerating = true
        defer { isGenerating = false }
        pdfURL = document.makePDF(ownerName: ownerName, ownerAddress: ownerAddress)
    }
}
