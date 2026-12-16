//
//  AppModelContainer.swift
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

import SwiftData

/// The one model container of the app, shared by its windows, Siri and Shortcuts.
enum AppModelContainer {
    static let shared: ModelContainer = {
        let schema = Schema([
            InventoryItem.self,
            Room.self,
            Brand.self,
            ItemCategory.self,
            Owner.self,
            ItemAttachment.self
        ])
        if ScreenshotMode.isOn {
            return screenshotContainer(for: schema)
        }
        let configuration = ModelConfiguration(
            schema: schema,
            cloudKitDatabase: .automatic
        )
        do {
            return try ModelContainer(for: schema, configurations: [configuration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    /// An in-memory container without iCloud, filled with the sample household.
    private static func screenshotContainer(for schema: Schema) -> ModelContainer {
        let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true, cloudKitDatabase: .none)
        do {
            let container = try ModelContainer(for: schema, configurations: [configuration])
            SampleDataGenerator.generate(in: container.mainContext)
            return container
        } catch {
            fatalError("Could not create the screenshot ModelContainer: \(error)")
        }
    }
}
