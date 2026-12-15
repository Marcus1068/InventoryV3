//
//  ItemAttachmentTests.swift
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
import SwiftData
import Testing
@testable import InventoryV3

@Suite("Item attachments")
struct ItemAttachmentTests {
    let store: TestModelStore
    let item: InventoryItem

    init() throws {
        store = try TestModelStore()
        item = store.item("Washing Machine")
    }

    private func drafts(_ titles: [String]) -> [AttachmentDraft] {
        titles.map { AttachmentDraft(kind: .photo, title: $0, data: Data($0.utf8)) }
    }

    @Test("Saving drafts inserts, orders and trims the attachments")
    func insert() throws {
        item.applyAttachments(drafts(["Type plate ", "Invoice"]), in: store.context)
        try store.context.save()
        #expect(item.sortedAttachments.map(\.title) == ["Type plate", "Invoice"])
        #expect(item.sortedAttachments.map(\.sortIndex) == [0, 1])
        #expect(try store.context.fetchCount(FetchDescriptor<ItemAttachment>()) == 2)
    }

    @Test("Removed drafts delete their attachment; kept ones are reordered and renamed")
    func update() throws {
        item.applyAttachments(drafts(["A", "B", "C"]), in: store.context)
        try store.context.save()
        var edited = item.sortedAttachments.map { AttachmentDraft(attachment: $0) }
        edited.remove(at: 1)
        edited.reverse()
        edited[0].title = "C renamed"
        let keptIDs = edited.map(\.id)
        item.applyAttachments(edited, in: store.context)
        try store.context.save()
        #expect(item.sortedAttachments.map(\.title) == ["C renamed", "A"])
        #expect(item.sortedAttachments.map(\.id) == keptIDs)
        #expect(try store.context.fetchCount(FetchDescriptor<ItemAttachment>()) == 2)
    }

    @Test("Deleting the item deletes its attachments")
    func cascade() throws {
        item.applyAttachments(drafts(["A", "B"]), in: store.context)
        try store.context.save()
        store.context.delete(item)
        try store.context.save()
        #expect(try store.context.fetchCount(FetchDescriptor<ItemAttachment>()) == 0)
    }

    @Test("A copy gets its own attachments with the same content")
    func duplicate() throws {
        item.applyAttachments(drafts(["Manual"]), in: store.context)
        try store.context.save()
        let copy = item.duplicate(in: store.context)
        try store.context.save()
        #expect(copy.sortedAttachments.map(\.title) == ["Manual"])
        #expect(copy.sortedAttachments.first?.id != item.sortedAttachments.first?.id)
        #expect(try store.context.fetchCount(FetchDescriptor<ItemAttachment>()) == 2)
    }

    @Test("A further document counts as a document; attachments count in storage")
    func documentsAndStorage() throws {
        #expect(!item.hasAnyDocument)
        item.applyAttachments(
            [
                AttachmentDraft(kind: .document, title: "Manual", data: Data(count: 300)),
                AttachmentDraft(kind: .photo, data: Data(count: 100))
            ],
            in: store.context
        )
        #expect(item.hasAnyDocument)
        #expect(InventoryItemPresentation(item: item).hasDocument)
        let usage = StorageUsage(items: [item])
        #expect(usage.documentCount == 1)
        #expect(usage.documentBytes == 300)
        #expect(usage.photoCount == 1)
        #expect(usage.photoBytes == 100)
    }

    @Test("Unknown kinds count as documents; empty attachments are ignored")
    func robustness() {
        let attachment = ItemAttachment()
        attachment.kind = "video"
        #expect(attachment.attachmentKind == .document)
        let empty = ItemAttachment()
        empty.data = Data()
        store.context.insert(empty)
        item.attachments = [empty]
        #expect(item.sortedAttachments.isEmpty)
    }

    @Test("File names are numbered, titled and safe")
    func fileNames() {
        #expect(AttachmentFiles.fileName(title: "Type plate", kind: .photo, position: 2) == "2 Type plate.jpg")
        #expect(AttachmentFiles.fileName(title: "a/b:c", kind: .document, position: 1) == "1 a-b-c.pdf")
        let untitled = AttachmentFiles.fileName(title: "  ", kind: .document, position: 3)
        #expect(untitled == "3 \(String(localized: AttachmentKind.document.title)).pdf")
    }
}
