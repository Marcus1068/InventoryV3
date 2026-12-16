//
//  ScreenshotMode.swift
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

/// A mode for taking App Store screenshots: launched with `-ScreenshotMode` in a debug build, the
/// app keeps its data in memory only, without iCloud, fills it with the sample household and
/// skips the splash screen, Spotlight indexing and reminders. The user's own data is never
/// touched. Release builds ignore the argument.
nonisolated enum ScreenshotMode {
    static let isOn: Bool = {
        #if DEBUG
        ProcessInfo.processInfo.arguments.contains("-ScreenshotMode")
        #else
        false
        #endif
    }()
}
