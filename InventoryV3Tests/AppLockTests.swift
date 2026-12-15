//
//  AppLockTests.swift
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
import Testing
@testable import InventoryV3

@Suite("App lock")
struct AppLockTests {
    let defaults: UserDefaults

    init() throws {
        defaults = try #require(UserDefaults(suiteName: "AppLockTests-\(UUID().uuidString)"))
    }

    private func lock(_ timeout: AppLockTimeout) -> AppLock {
        defaults.set(timeout.rawValue, forKey: AppLockTimeout.storageKey)
        return AppLock(defaults: defaults)
    }

    @Test("Stored values stay the same, as they are saved")
    func storedValues() {
        #expect(AppLockTimeout.allCases.map(\.rawValue) == ["off", "immediately", "oneMinute", "fifteenMinutes"])
    }

    @Test("Each timeout decides by the time spent in the background")
    func timeouts() {
        let away = Date(timeIntervalSince1970: 1000)
        #expect(!AppLockTimeout.off.requiresUnlock(backgroundDate: away, now: away.addingTimeInterval(9999)))
        #expect(AppLockTimeout.immediately.requiresUnlock(backgroundDate: away, now: away))
        #expect(!AppLockTimeout.oneMinute.requiresUnlock(backgroundDate: away, now: away.addingTimeInterval(59)))
        #expect(AppLockTimeout.oneMinute.requiresUnlock(backgroundDate: away, now: away.addingTimeInterval(60)))
        #expect(!AppLockTimeout.fifteenMinutes.requiresUnlock(backgroundDate: away, now: away.addingTimeInterval(899)))
        #expect(!AppLockTimeout.immediately.requiresUnlock(backgroundDate: nil, now: away))
    }

    @Test("Off never locks or covers")
    func off() {
        let appLock = lock(.off)
        #expect(!appLock.isLocked)
        appLock.didEnterBackground(at: .now)
        #expect(!appLock.isCovered)
        appLock.didBecomeActive(at: .now.addingTimeInterval(3600))
        #expect(!appLock.isLocked)
    }

    @Test("A lock starts locked, covers in the background and locks after the timeout")
    func lockAfterTimeout() {
        let appLock = lock(.oneMinute)
        #expect(appLock.isLocked)
        let away = Date(timeIntervalSince1970: 0)
        appLock.didEnterBackground(at: away)
        #expect(appLock.isCovered)
        appLock.didBecomeActive(at: away.addingTimeInterval(30))
        #expect(!appLock.isCovered)
        appLock.didEnterBackground(at: away)
        appLock.didBecomeActive(at: away.addingTimeInterval(61))
        #expect(appLock.isLocked)
    }

    @Test("Turning the lock off unlocks at once")
    func turningOff() {
        let appLock = lock(.immediately)
        #expect(appLock.isLocked)
        defaults.set(AppLockTimeout.off.rawValue, forKey: AppLockTimeout.storageKey)
        appLock.timeoutChanged()
        #expect(!appLock.isLocked)
    }
}
