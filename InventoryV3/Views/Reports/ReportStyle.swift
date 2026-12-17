//
//  ReportStyle.swift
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

/// Colors of the printed reports. Reports are paper-white in dark mode too, so these are fixed.
enum ReportStyle {
    static let accent = Color(red: 0.28, green: 0.12, blue: 0.72)
    /// Body text: a very dark blue-grey, softer than black.
    static let ink = Color(red: 0.10, green: 0.10, blue: 0.18)
    /// Thin lines between rows and around tiles.
    static let hairline = Color(red: 0.82, green: 0.82, blue: 0.87)
    static let secondaryText = Color(red: 0.35, green: 0.35, blue: 0.35)
    static let footerText = Color(red: 0.30, green: 0.30, blue: 0.30)
    static let stripe = Color(red: 0.96, green: 0.96, blue: 1.00)
    /// Behind a section heading: the accent at 12 % on white.
    static let sectionBackground = Color(red: 0.914, green: 0.894, blue: 0.966)
    /// Notes that need attention soon, such as a warranty that ends within weeks.
    static let warning = Color(red: 0.68, green: 0.30, blue: 0.00)
    /// Notes about something that has already happened, such as an ended warranty.
    static let critical = Color(red: 0.75, green: 0.10, blue: 0.10)

    /// Behind the report pages in the preview: light grey, or dark grey in dark mode, so the
    /// title bar above it stays readable.
    static func desk(for colorScheme: ColorScheme) -> Color {
        colorScheme == .dark
            ? Color(red: 0.11, green: 0.11, blue: 0.12)
            : Color(red: 0.88, green: 0.89, blue: 0.92)
    }

    /// Behind the title card: a light accent tint that fades to white. Printed in black and
    /// white it is a soft grey that fades out, uses little toner and keeps dark text readable.
    static let banner = LinearGradient(
        stops: [
            .init(color: Color(red: 0.86, green: 0.83, blue: 0.96), location: 0),
            .init(color: Color(red: 0.94, green: 0.93, blue: 0.99), location: 0.55),
            .init(color: .white, location: 1)
        ],
        startPoint: .leading,
        endPoint: .trailing
    )
}
