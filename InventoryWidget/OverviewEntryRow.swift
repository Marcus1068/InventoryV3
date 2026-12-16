//
//  OverviewEntryRow.swift
//  InventoryWidget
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

/// One item in a list of the widget: its name, and when its warranty ends or to whom it is lent.
struct OverviewEntryRow: View {
    enum Style {
        case warranty
        case lent
    }

    let entry: WidgetSnapshot.Entry
    let style: Style

    var body: some View {
        HStack {
            Text(entry.name)
                .font(.subheadline)
                .lineLimit(1)
            Spacer(minLength: 4)
            switch style {
            case .warranty:
                if let date = entry.date {
                    Text(date, format: .dateTime.day().month(.abbreviated))
                        .font(.caption)
                        .foregroundStyle(.orange)
                }
            case .lent:
                Text(entry.person)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
        }
    }
}
