//
//  DocumentPrinter.swift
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

import UIKit

/// Shows the system print dialog for a document. SwiftUI has no print API on iOS and
/// Mac Catalyst, so this uses UIKit's print controller.
enum DocumentPrinter {
    /// Opens the print dialog for the PDF at `url`.
    /// - Parameter jobName: The name of the print job, shown in the printer queue.
    static func printPDF(at url: URL, jobName: String) {
        present(url, outputType: .general, jobName: jobName)
    }

    /// Opens the print dialog for a PDF document held in memory, such as a stored receipt.
    static func printPDF(_ data: Data, jobName: String) {
        present(data, outputType: .general, jobName: jobName)
    }

    /// Opens the print dialog for a photo, printed on photo settings and fitted to the page.
    static func printImage(_ image: UIImage, jobName: String) {
        present(image, outputType: .photo, jobName: jobName)
    }

    /// Whether this device can print at all; false, for example, in some simulators.
    static var isAvailable: Bool { UIPrintInteractionController.isPrintingAvailable }

    private static func present(_ printingItem: Any, outputType: UIPrintInfo.OutputType, jobName: String) {
        let printInfo = UIPrintInfo.printInfo()
        printInfo.outputType = outputType
        printInfo.jobName = jobName

        let controller = UIPrintInteractionController.shared
        controller.printInfo = printInfo
        controller.printingItem = printingItem
        controller.present(animated: true)
    }
}
