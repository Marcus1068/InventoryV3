//
//  ReportPrintCommand.swift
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

/// Offers a report page's report to the menu bar, so ⌘P prints it. The offer stands only
/// while the page is on screen: not while another tab, a pushed page or the PDF preview
/// (which prints with ⌘P itself) covers it.
struct ReportPrintCommand<Report: View>: ViewModifier {
    let document: ReportDocument<Report>
    let isEnabled: Bool

    @State private var isVisible = false

    func body(content: Content) -> some View {
        content
            .onAppear { isVisible = true }
            .onDisappear { isVisible = false }
            .focusedSceneValue(
                \.reportPrint,
                isVisible && isEnabled && DocumentPrinter.isAvailable
                    ? ReportPrintAction(perform: document.printReport)
                    : nil
            )
    }
}

extension View {
    /// Lets ⌘P print `document` while this page is on screen and `isEnabled` is true.
    func reportPrintCommand<Report: View>(_ document: ReportDocument<Report>, isEnabled: Bool) -> some View {
        modifier(ReportPrintCommand(document: document, isEnabled: isEnabled))
    }
}
