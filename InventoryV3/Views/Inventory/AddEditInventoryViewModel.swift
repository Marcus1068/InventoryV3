//
//  AddEditInventoryViewModel.swift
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

import Foundation
import Observation
import SwiftData

@Observable
final class AddEditInventoryViewModel {
    var name: String
    var price: Double
    var quantity: Int
    var remark: String
    var serialNumber: String
    var warrantyMonths: Int
    /// `nil` when the purchase date is unknown.
    var purchaseDate: Date?
    var imageData: Data?
    var pdfData: Data?
    var selectedRoom: Room?
    var selectedBrand: Brand?
    var selectedCategory: ItemCategory?
    var selectedOwner: Owner?
    /// Lending and disposal.
    var status: ItemStatusDraft
    /// Further photos and documents, written on Save.
    var attachments: [AttachmentDraft]

    /// The first guess when the purchase date is turned on: the day the item was added.
    private let suggestedPurchaseDate: Date

    /// Whether the purchase date is known; turning it on starts with the suggested date.
    var hasPurchaseDate: Bool {
        get { purchaseDate != nil }
        set { purchaseDate = newValue ? (purchaseDate ?? suggestedPurchaseDate) : nil }
    }

    /// The purchase date for the date picker, which needs a value even when the date is unknown.
    var purchaseDateSelection: Date {
        get { purchaseDate ?? suggestedPurchaseDate }
        set { purchaseDate = newValue }
    }

    var canSave: Bool {
        !name.isEmpty
            && selectedRoom != nil
            && selectedBrand != nil
            && selectedCategory != nil
            && selectedOwner != nil
    }

    init(item: InventoryItem?) {
        name = item?.name ?? ""
        price = item?.price ?? 0.0
        quantity = item?.pieces ?? 1
        remark = item?.remark ?? ""
        serialNumber = item?.serialNumber ?? ""
        warrantyMonths = item?.warrantyMonths ?? 0
        // A new item is usually bought today; an existing one keeps what it has.
        purchaseDate = item == nil ? .now : item?.purchaseDate
        suggestedPurchaseDate = item?.dateAdded ?? .now
        imageData = item?.imageData
        pdfData = item?.pdfData
        selectedRoom = item?.room
        selectedBrand = item?.brand
        selectedCategory = item?.category
        selectedOwner = item?.owner
        status = ItemStatusDraft(item: item)
        attachments = item?.sortedAttachments.map { AttachmentDraft(attachment: $0) } ?? []
    }

    /// Adds a further photo or document at the end, titled for a document after its file.
    func addAttachment(_ kind: AttachmentKind, data: Data, title: String = "") {
        guard !data.isEmpty else { return }
        attachments.append(AttachmentDraft(kind: kind, title: title, data: data))
    }

    func save(item: InventoryItem?, context: ModelContext) {
        let target = item ?? InventoryItem()
        target.name = name
        target.price = price
        target.quantity = max(quantity, 1)
        target.remark = remark
        target.serialNumber = serialNumber
        target.warrantyMonths = warrantyMonths
        target.purchaseDate = purchaseDate
        target.imageData = imageData
        target.pdfData = pdfData
        target.room = selectedRoom
        target.brand = selectedBrand
        target.category = selectedCategory
        target.owner = selectedOwner
        status.apply(to: target)
        if item == nil {
            context.insert(target)
        }
        target.applyAttachments(attachments, in: context)
        context.nameUndoAction(item == nil ? "Add “\(name)”" : "Edit “\(name)”")
        // Saved now, not on the next autosave, so it survives a quit and reminders update at once.
        try? context.save()
    }
}
