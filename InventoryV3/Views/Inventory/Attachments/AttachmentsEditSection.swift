//
//  AttachmentsEditSection.swift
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

import PhotosUI
import SwiftUI

/// Further photos and documents in the edit form. Adding a document or taking a photo is
/// handled by the form, which owns the file importer and the camera.
struct AttachmentsEditSection: View {
    @Bindable var viewModel: AddEditInventoryViewModel
    let onTakePhoto: () -> Void
    let onAddDocuments: () -> Void

    @State private var pickedPhotos: [PhotosPickerItem] = []

    var body: some View {
        Section {
            ForEach($viewModel.attachments) { $draft in
                AttachmentEditRow(draft: $draft) {
                    viewModel.attachments.removeAll { $0.id == draft.id }
                }
            }
            .onMove { viewModel.attachments.move(fromOffsets: $0, toOffset: $1) }
            PhotosPicker(selection: $pickedPhotos, maxSelectionCount: 20, matching: .images) {
                Label("Add Photos", systemImage: "photo.badge.plus")
            }
            #if !targetEnvironment(macCatalyst)
            if UIImagePickerController.isSourceTypeAvailable(.camera) {
                Button("Take Photo", systemImage: "camera", action: onTakePhoto)
            }
            #endif
            Button("Add Documents", systemImage: "doc.badge.plus", action: onAddDocuments)
        } header: {
            Text("More Photos & Documents")
        } footer: {
            Text("Type plates, invoices, manuals – anything that helps with a claim.")
        }
        .task(id: pickedPhotos) {
            guard !pickedPhotos.isEmpty else { return }
            for picked in pickedPhotos {
                if let data = try? await picked.loadTransferable(type: Data.self),
                   let image = UIImage(data: data),
                   let scaled = ImageHelper.downscaled(image, maxDimension: ImageHelper.attachmentDimension) {
                    viewModel.addAttachment(.photo, data: scaled)
                }
            }
            pickedPhotos = []
        }
    }
}
