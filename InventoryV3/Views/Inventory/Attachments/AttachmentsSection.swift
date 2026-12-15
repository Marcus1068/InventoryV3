//
//  AttachmentsSection.swift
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

import QuickLook
import SwiftUI

/// Further photos and documents on the item page: the photos as a strip, the documents as a
/// list. Tapping one opens Quick Look, which pages through all of them.
struct AttachmentsSection: View {
    let item: InventoryItem

    @State private var previewURL: URL?
    @State private var previewURLs: [URL] = []

    var body: some View {
        let attachments = item.sortedAttachments
        let photos = attachments.filter { $0.attachmentKind == .photo }
        let documents = attachments.filter { $0.attachmentKind == .document }
        if !attachments.isEmpty {
            Section("More Photos & Documents") {
                if !photos.isEmpty {
                    ScrollView(.horizontal) {
                        HStack {
                            ForEach(photos) { photo in
                                Button {
                                    open(photo, among: attachments)
                                } label: {
                                    AttachmentThumbnail(data: photo.data ?? Data(), kind: .photo, isLarge: true)
                                }
                                .buttonStyle(.plain)
                                .accessibilityLabel(AttachmentsSection.title(of: photo))
                            }
                        }
                    }
                    .scrollIndicators(.hidden)
                }
                ForEach(documents) { document in
                    Button {
                        open(document, among: attachments)
                    } label: {
                        Label {
                            Text(verbatim: AttachmentsSection.title(of: document))
                        } icon: {
                            Image(systemName: AttachmentKind.document.symbolName)
                        }
                    }
                }
            }
            .quickLookPreview($previewURL, in: previewURLs)
        }
    }

    /// The title, or the kind when the attachment has none.
    static func title(of attachment: ItemAttachment) -> String {
        attachment.title.isEmpty ? String(localized: attachment.attachmentKind.title) : attachment.title
    }

    private func open(_ attachment: ItemAttachment, among attachments: [ItemAttachment]) {
        let urls = AttachmentFiles.write(attachments, itemID: item.id)
        guard let index = attachments.firstIndex(of: attachment), index < urls.count else { return }
        previewURLs = urls
        previewURL = urls[index]
    }
}
