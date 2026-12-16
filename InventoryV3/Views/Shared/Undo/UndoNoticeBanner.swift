//
//  UndoNoticeBanner.swift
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

/// A floating note such as "Lamp deleted" with an Undo button.
struct UndoNoticeBanner: View {
    let message: LocalizedStringResource
    let onUndo: () -> Void

    var body: some View {
        HStack {
            Text(message)
                .lineLimit(2)
            Spacer()
            Button("Undo", systemImage: "arrow.uturn.backward", action: onUndo)
                .bold()
        }
        .padding()
        .glassEffect(.regular, in: .capsule)
        .padding()
        .frame(maxWidth: 560)
        .accessibilityElement(children: .combine)
        .accessibilityAction(named: Text("Undo"), onUndo)
    }
}

#Preview {
    UndoNoticeBanner(message: "Lamp deleted") {}
}
