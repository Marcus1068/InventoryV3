//
//  AboutView.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 09.03.26.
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
import SwiftData

// MARK: - What's New card

private struct WhatsNewFeature: Identifiable {
    let id = UUID()
    let icon: String
    let title: LocalizedStringResource
    let description: LocalizedStringResource
}

private struct WhatsNewCard: View {
    let version: String
    let features: [WhatsNewFeature]

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .firstTextBaseline) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("What's New")
                        .font(.title2)
                        .bold()
                    Text("Version \(version)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "sparkles")
                    .font(.title)
                    .foregroundStyle(.yellow)
            }

            Divider()

            ForEach(features) { feature in
                HStack(alignment: .top, spacing: 14) {
                    Image(systemName: feature.icon)
                        .font(.title3)
                        .foregroundStyle(.tint)
                        .frame(width: 28, alignment: .center)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(feature.title)
                            .bold()
                        Text(feature.description)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
        }
        .padding()
        .background(.regularMaterial, in: .rect(cornerRadius: 16))
    }
}

// MARK: - Privacy card

private struct PrivacyPoint: Identifiable {
    let id = UUID()
    let icon: String
    let title: LocalizedStringResource
    let description: LocalizedStringResource
}

private struct PrivacyCard: View {
    private let points: [PrivacyPoint] = [
        PrivacyPoint(
            icon: "icloud.fill",
            title: "iCloud Storage & Sync",
            description: """
                All your inventory data is stored exclusively in your personal iCloud account and synced across your \
                Apple devices. No third-party servers are involved.
                """
        ),
        PrivacyPoint(
            icon: "lock.shield.fill",
            title: "No Data Collection",
            description: """
                This app does not collect, transmit, or process any personal or inventory data outside of your iCloud \
                account. Your data is yours alone.
                """
        ),
        PrivacyPoint(
            icon: "eye.slash.fill",
            title: "No Tracking",
            description: """
                No analytics, advertising SDKs, or tracking frameworks are used. Your usage of this app is never \
                monitored or profiled.
                """
        ),
        PrivacyPoint(
            icon: "person.slash.fill",
            title: "No Account Required",
            description: """
                No registration, login, or user account beyond your Apple ID is required. There is no backend service \
                associated with this app.
                """
        ),
        PrivacyPoint(
            icon: "photo.fill",
            title: "Photos & Documents Stay Local",
            description: """
                Photos and PDF documents attached to items are stored only in your iCloud database. They are never \
                uploaded to any external service.
                """
        ),
        PrivacyPoint(
            icon: "checkmark.shield.fill",
            title: "Apple Privacy Standards",
            description: """
                This app is built to comply with Apple's App Store privacy guidelines and applicable data protection \
                regulations including GDPR.
                """
        )
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .firstTextBaseline) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Privacy")
                        .font(.title2)
                        .bold()
                    Text("Your data, your control")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "lock.shield.fill")
                    .font(.title)
                    .foregroundStyle(.green)
            }

            Divider()

            ForEach(points) { point in
                HStack(alignment: .top, spacing: 14) {
                    Image(systemName: point.icon)
                        .font(.title3)
                        .foregroundStyle(.green)
                        .frame(width: 28, alignment: .center)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(point.title)
                            .bold()
                        Text(point.description)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
        }
        .padding()
        .background(.regularMaterial, in: .rect(cornerRadius: 16))
    }
}

// MARK: - About View

/// App information: logo, what's new, links, legal and privacy. Shown from Settings.
struct AboutView: View {
    var body: some View {
        List {
            Section {
                AboutLogoView()
            }
            .listRowBackground(Color.clear)

            Section {
                WhatsNewCard(
                    version: Bundle.main.appVersion,
                    features: [
                        WhatsNewFeature(
                            icon: "drop.halffull",
                            title: "Print-Friendly Reports",
                            description: """
                                The report title is now light: it looks good in black and white too and saves toner.
                                """
                        ),
                        WhatsNewFeature(
                            icon: "printer",
                            title: "Print Reports",
                            description: """
                                Print any report right from its page or from the preview – on the Mac also with ⌘P.
                                """
                        ),
                        WhatsNewFeature(
                            icon: "doc.richtext",
                            title: "New Report Design",
                            description: """
                                Reports show key figures, subtotals for each room and a summary at the end. The \
                                completeness report is now a PDF too.
                                """
                        ),
                        WhatsNewFeature(
                            icon: "waveform.circle",
                            title: "Siri & Shortcuts",
                            description: """
                                Ask Siri what your inventory is worth, what is in a room, which warranties end soon \
                                or what you lent.
                                """
                        ),
                        WhatsNewFeature(
                            icon: "widget.small",
                            title: "Widget",
                            description: """
                                See the total value, warranties that end soon and lent items on your Home Screen \
                                and Lock Screen.
                                """
                        ),
                        WhatsNewFeature(
                            icon: "wand.and.sparkles",
                            title: "Suggestions",
                            description: """
                                Apple Intelligence suggests the room, brand and category from the name – on your \
                                device, where available.
                                """
                        ),
                        WhatsNewFeature(
                            icon: "arrow.uturn.backward",
                            title: "Undo",
                            description: """
                                Deleted something by mistake? Tap Undo, shake your iPhone or press ⌘Z on the Mac.
                                """
                        ),
                        WhatsNewFeature(
                            icon: "lightbulb",
                            title: "Tips",
                            description: """
                                Short tips show where to find the sample data, serial number scanning and reports.
                                """
                        )
                    ]
                )
            }
            .listRowBackground(Color.clear)
            .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 16))

            Section {
                Link(destination: AppLinks.support) {
                    Label("Help & Support", systemImage: "questionmark.bubble")
                }
            } header: {
                Text("Help")
            } footer: {
                Text("Answers to common questions, and how to report a problem.")
            }

            Section("Legal") {
                VStack(alignment: .leading, spacing: 6) {
                    Text("© \(Date.now.formatted(.dateTime.year())) Marcus Deuß")
                        .bold()
                    Text("All rights reserved.")
                        .foregroundStyle(.secondary)
                }
                LabeledContent("Version", value: Bundle.main.appVersion)
                    .foregroundStyle(.secondary)
                Link(destination: URL(string: "https://www.apache.org/licenses/LICENSE-2.0")!) {
                    Label("Apache License 2.0", systemImage: "doc.plaintext")
                }
            }

            Section {
                PrivacyCard()
            }
            .listRowBackground(Color.clear)
            .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 16))
        }
        .navigationTitle("About")
        .themedBackground()
    }
}

extension Bundle {
    var appVersion: String {
        infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }
}

#Preview {
    NavigationStack {
        AboutView()
    }
}
