//
//  DamageIncident.swift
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

/// The kind of loss reported in a damage claim.
enum DamageIncident: String, CaseIterable, Identifiable {
    case burglary
    case fire
    case water
    case storm
    case accident
    case other

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .burglary: "Burglary or Theft"
        case .fire: "Fire"
        case .water: "Water Damage"
        case .storm: "Storm or Hail"
        case .accident: "Accidental Damage"
        case .other: "Other"
        }
    }

    var symbolName: String {
        switch self {
        case .burglary: "lock.open"
        case .fire: "flame"
        case .water: "drop"
        case .storm: "cloud.bolt.rain"
        case .accident: "hammer"
        case .other: "exclamationmark.triangle"
        }
    }
}
