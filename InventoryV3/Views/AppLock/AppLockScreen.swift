//
//  AppLockScreen.swift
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

/// What a locked app shows instead of the inventory.
struct AppLockScreen: View {
    let lock: AppLock

    var body: some View {
        VStack {
            Spacer()
            Image(systemName: "lock.fill")
                .font(.largeTitle)
                .foregroundStyle(.secondary)
                .accessibilityHidden(true)
            Text("Inventory Is Locked")
                .font(.title2)
                .bold()
            Button {
                Task { await lock.unlock() }
            } label: {
                Label {
                    Text("Unlock with \(Text(AppLock.methodName))")
                } icon: {
                    Image(systemName: AppLock.methodSymbol)
                }
            }
            .buttonStyle(.glassProminent)
            .disabled(lock.isAuthenticating)
            .padding(.top)
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.regularMaterial)
    }
}
