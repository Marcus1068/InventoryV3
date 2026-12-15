//
//  ReminderSettings.swift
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

import Foundation

/// Which reminders the user wants, stored in the user defaults of this device.
struct ReminderSettings: Equatable {
    static let warrantyEnabledKey = "warrantyRemindersEnabled"
    static let warrantyLeadDaysKey = "warrantyReminderLeadDays"
    static let returnEnabledKey = "returnRemindersEnabled"

    /// The lead times offered for warranty reminders, in days.
    static let leadDayChoices = [7, 14, 30, 60, 90]
    static let defaultLeadDays = 30

    var warrantyEnabled = false
    var warrantyLeadDays = Self.defaultLeadDays
    var returnEnabled = false

    /// Whether any reminder is turned on.
    var isAnyEnabled: Bool { warrantyEnabled || returnEnabled }

    init(warrantyEnabled: Bool = false, warrantyLeadDays: Int = Self.defaultLeadDays, returnEnabled: Bool = false) {
        self.warrantyEnabled = warrantyEnabled
        self.warrantyLeadDays = warrantyLeadDays
        self.returnEnabled = returnEnabled
    }

    init(defaults: UserDefaults) {
        warrantyEnabled = defaults.bool(forKey: Self.warrantyEnabledKey)
        let leadDays = defaults.integer(forKey: Self.warrantyLeadDaysKey)
        warrantyLeadDays = leadDays > 0 ? leadDays : Self.defaultLeadDays
        returnEnabled = defaults.bool(forKey: Self.returnEnabledKey)
    }
}
