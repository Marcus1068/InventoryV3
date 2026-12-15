//
//  SerialNumberScanSheet.swift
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

#if !targetEnvironment(macCatalyst)
import SwiftUI

/// The scanner in a sheet, with a hint and a Cancel button.
struct SerialNumberScanSheet: View {
    let onScan: (String) -> Void

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            SerialNumberScanner { serial in
                onScan(serial)
                dismiss()
            }
            .ignoresSafeArea()
            .overlay(alignment: .bottom) {
                Text("Point the camera at the type plate, then tap the serial number.")
                    .font(.callout)
                    .multilineTextAlignment(.center)
                    .padding()
                    .glassEffect(.regular, in: .rect(cornerRadius: 16))
                    .padding()
            }
            .navigationTitle("Scan Serial Number")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}
#endif
