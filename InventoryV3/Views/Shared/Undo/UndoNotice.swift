//
//  UndoNotice.swift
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

/// The short note with an Undo button that a window shows after something was deleted.
/// One per window; views reach it through the environment.
@Observable
final class UndoNotice {
    /// What was just done, or `nil` while no note is shown.
    private(set) var message: LocalizedStringResource?
    /// Changes with every note, so an older note's timer does not hide a newer one.
    private(set) var generation = 0

    /// How long a note stays on screen.
    static let duration: Duration = .seconds(6)

    func show(_ message: LocalizedStringResource) {
        self.message = message
        generation += 1
    }

    func dismiss() {
        message = nil
    }

    /// Hides the note of `generation` once its time is up, unless a newer one replaced it.
    func dismiss(after generation: Int) {
        if generation == self.generation {
            message = nil
        }
    }
}
