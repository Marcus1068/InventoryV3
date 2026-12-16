//
//  IntentRouter.swift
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
import Observation

/// Hands what Siri or Shortcuts asked the app to show to the window in front.
@Observable
final class IntentRouter {
    static let shared = IntentRouter()

    /// What an intent asked the app to show.
    enum Request: Equatable {
        case openItem(UUID)
        case addItem
    }

    /// The request no window has taken yet.
    private(set) var pendingRequest: Request?

    func send(_ request: Request) {
        pendingRequest = request
    }

    /// Hands over the pending request, once.
    func takePendingRequest() -> Request? {
        defer { pendingRequest = nil }
        return pendingRequest
    }
}
