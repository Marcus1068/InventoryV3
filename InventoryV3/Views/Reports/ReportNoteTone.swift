//
//  ReportNoteTone.swift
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

import Foundation
import SwiftUI

/// How a note under an item's price is coloured in a report.
nonisolated enum ReportNoteTone: Equatable, Sendable {
    /// Grey, for information.
    case standard
    /// Orange, for something that needs attention soon.
    case warning
    /// Red, for something that has already happened.
    case critical

    /// How many days before its end a warranty counts as ending soon.
    static let warrantyWarningDays = 90

    /// The tone of a warranty that ends at `end`: red once it has ended, orange within
    /// `warrantyWarningDays`, grey otherwise or without a warranty.
    static func warranty(endingAt end: Date?, now: Date = .now, calendar: Calendar = .current) -> Self {
        guard let end else { return .standard }
        guard end > now else { return .critical }
        let warningStart = calendar.date(byAdding: .day, value: -warrantyWarningDays, to: end) ?? end
        return now >= warningStart ? .warning : .standard
    }
}

extension ReportNoteTone {
    /// The tone of `item`'s warranty.
    @MainActor
    static func warranty(of item: InventoryItem, now: Date = .now) -> Self {
        warranty(endingAt: item.warrantyEnd, now: now)
    }

    var color: Color {
        switch self {
        case .standard: ReportStyle.secondaryText
        case .warning: ReportStyle.warning
        case .critical: ReportStyle.critical
        }
    }
}
