//
//  AddEditInventoryView.swift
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
import TipKit
import SwiftData
import PhotosUI
import UniformTypeIdentifiers
import PDFKit
import QuickLook

// MARK: - Sheet Destination

private enum AddRelatedSheet: Identifiable {
    case room, brand, category, owner
    var id: Self { self }
}

// MARK: - Section Views

private struct DetailsSection: View {
    @Bindable var viewModel: AddEditInventoryViewModel

    @State private var showingScanner = false

    var body: some View {
        Section("Item Details") {
            TextField("Name", text: $viewModel.name)
            HStack {
                TextField("Serial Number", text: $viewModel.serialNumber)
                #if !targetEnvironment(macCatalyst)
                if SerialNumberScanner.isAvailable {
                    Button("Scan Serial Number", systemImage: "text.viewfinder") {
                        SerialNumberScanTip().invalidate(reason: .actionPerformed)
                        showingScanner = true
                    }
                    .labelStyle(.iconOnly)
                    .buttonStyle(.borderless)
                    .popoverTip(SerialNumberScanTip())
                }
                #endif
            }
            HStack {
                Text("Price")
                Spacer()
                TextField(
                    "0.00",
                    value: $viewModel.price,
                    format: .number.precision(.fractionLength(2))
                )
                .multilineTextAlignment(.trailing)
                .keyboardType(.decimalPad)
            }
            Stepper(value: $viewModel.quantity, in: 1...9999) {
                LabeledContent("Quantity", value: viewModel.quantity, format: .number)
            }
            if viewModel.quantity > 1 {
                LabeledContent("Total Value") {
                    Text(
                        viewModel.price * Double(viewModel.quantity),
                        format: .currency(code: InventoryItemPresentation.currencyCode)
                    )
                    .monospacedDigit()
                }
            }
            TextField("Remarks", text: $viewModel.remark, axis: .vertical)
                .lineLimit(3, reservesSpace: true)
        }
        #if !targetEnvironment(macCatalyst)
        .fullScreenCover(isPresented: $showingScanner) {
            SerialNumberScanSheet { viewModel.serialNumber = $0 }
        }
        #endif
    }
}

private struct PhotoSection: View {
    @Bindable var viewModel: AddEditInventoryViewModel
    @Binding var selectedPhotoItem: PhotosPickerItem?
    @Binding var showingCamera: Bool
    @Binding var showingRemoveImageAlert: Bool

    var body: some View {
        Section("Photo") {
            if let data = viewModel.imageData, let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFit()
                    .frame(maxHeight: 200)
                    .clipShape(.rect(cornerRadius: 8))
                Button("Remove Photo", role: .destructive) {
                    showingRemoveImageAlert = true
                }
            }
            PhotosPicker(selection: $selectedPhotoItem, matching: .images) {
                Label("Choose from Library", systemImage: "photo.on.rectangle")
            }
            #if !targetEnvironment(macCatalyst)
            if UIImagePickerController.isSourceTypeAvailable(.camera) {
                Button("Take Photo", systemImage: "camera") {
                    showingCamera = true
                }
            }
            #endif
        }
    }
}

private struct DocumentSection: View {
    @Bindable var viewModel: AddEditInventoryViewModel
    @Binding var showingFilePicker: Bool

    @State private var thumbnail: UIImage?
    @State private var previewURL: URL?

    var body: some View {
        Section("Document") {
            if let pdfData = viewModel.pdfData {
                if let thumbnail {
                    Button {
                        let url = URL.temporaryDirectory.appending(path: "document-preview.pdf")
                        try? pdfData.write(to: url)
                        previewURL = url
                    } label: {
                        VStack(alignment: .leading, spacing: 8) {
                            Image(uiImage: thumbnail)
                                .resizable()
                                .scaledToFit()
                                .frame(maxWidth: .infinity, maxHeight: 240)
                                .clipShape(.rect(cornerRadius: 6))
                                .shadow(color: .black.opacity(0.15), radius: 4, x: 0, y: 2)
                            Label("Tap to preview PDF", systemImage: "doc.fill")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 4)
                    }
                    .buttonStyle(.plain)
                } else {
                    Label("PDF attached", systemImage: "doc.fill")
                        .foregroundStyle(.secondary)
                }
                Button("Remove PDF", role: .destructive) {
                    viewModel.pdfData = nil
                    thumbnail = nil
                }
            } else {
                Button("Attach PDF", systemImage: "doc.badge.plus") {
                    showingFilePicker = true
                }
            }
        }
        .task(id: viewModel.pdfData) {
            guard let data = viewModel.pdfData,
                  let document = PDFDocument(data: data),
                  let page = document.page(at: 0) else {
                thumbnail = nil
                return
            }
            let pageSize = page.bounds(for: .mediaBox).size
            let scale = 600.0 / max(pageSize.width, pageSize.height)
            let size = CGSize(width: pageSize.width * scale, height: pageSize.height * scale)
            thumbnail = page.thumbnail(of: size, for: .mediaBox)
        }
        .quickLookPreview($previewURL)
    }
}

private struct ClassifySection: View {
    @Bindable var viewModel: AddEditInventoryViewModel
    let rooms: [Room]
    let brands: [Brand]
    let categories: [ItemCategory]
    let owners: [Owner]
    @Binding var addRelatedSheet: AddRelatedSheet?

    var body: some View {
        Section("Classify") {
            if ItemSuggester.isAvailable {
                ItemSuggestionRow(viewModel: viewModel, rooms: rooms, brands: brands, categories: categories)
            }
            Picker("Room", selection: $viewModel.selectedRoom) {
                Text("Select Room").tag(Optional<Room>.none)
                ForEach(rooms) { room in
                    Label(room.name, systemImage: room.displaySymbolName).tag(Optional(room))
                }
            }
            addNewButton("Add New Room…") { addRelatedSheet = .room }
            Picker("Brand", selection: $viewModel.selectedBrand) {
                Text("Select Brand").tag(Optional<Brand>.none)
                ForEach(brands) { brand in
                    Label(brand.name, systemImage: brand.displaySymbolName).tag(Optional(brand))
                }
            }
            addNewButton("Add New Brand…") { addRelatedSheet = .brand }
            Picker("Category", selection: $viewModel.selectedCategory) {
                Text("Select Category").tag(Optional<ItemCategory>.none)
                ForEach(categories) { category in
                    Label(category.name, systemImage: category.displaySymbolName).tag(Optional(category))
                }
            }
            addNewButton("Add New Category…") { addRelatedSheet = .category }
            Picker("Owner", selection: $viewModel.selectedOwner) {
                Text("Select Owner").tag(Optional<Owner>.none)
                ForEach(owners) { owner in
                    Text(owner.name).tag(Optional(owner))
                }
            }
            addNewButton("Add New Owner…") { addRelatedSheet = .owner }
        }
    }

    private func addNewButton(_ title: LocalizedStringKey, action: @escaping () -> Void) -> some View {
        Button(title, systemImage: "plus", action: action)
            .buttonStyle(.glass)
            .font(.subheadline)
            .frame(maxWidth: .infinity)
            .listRowBackground(Color.clear)
    }
}

// MARK: - View

struct AddEditInventoryView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @Query(sort: \Room.name) private var rooms: [Room]
    @Query(sort: \Brand.name) private var brands: [Brand]
    @Query(sort: \ItemCategory.name) private var categories: [ItemCategory]
    @Query(sort: \Owner.name) private var owners: [Owner]

    let item: InventoryItem?

    @State private var viewModel: AddEditInventoryViewModel
    @State private var selectedPhotoItem: PhotosPickerItem?
    @State private var showingCamera = false
    @State private var showingFilePicker = false
    /// Whether the file importer and camera add further attachments rather than the receipt
    /// and main photo; one importer serves both, as a view takes only one.
    @State private var addsAttachments = false
    @State private var showingRemoveImageAlert = false
    @State private var addRelatedSheet: AddRelatedSheet?

    init(item: InventoryItem?) {
        self.item = item
        _viewModel = State(initialValue: AddEditInventoryViewModel(item: item))
    }

    var body: some View {
        NavigationStack {
            Form {
                DetailsSection(viewModel: viewModel)
                PurchaseWarrantySection(viewModel: viewModel)
                PhotoSection(
                    viewModel: viewModel,
                    selectedPhotoItem: $selectedPhotoItem,
                    showingCamera: $showingCamera,
                    showingRemoveImageAlert: $showingRemoveImageAlert
                )
                DocumentSection(viewModel: viewModel, showingFilePicker: $showingFilePicker)
                AttachmentsEditSection(
                    viewModel: viewModel,
                    onTakePhoto: {
                        addsAttachments = true
                        showingCamera = true
                    },
                    onAddDocuments: {
                        addsAttachments = true
                        showingFilePicker = true
                    }
                )
                ClassifySection(
                    viewModel: viewModel,
                    rooms: rooms,
                    brands: brands,
                    categories: categories,
                    owners: owners,
                    addRelatedSheet: $addRelatedSheet
                )
                ItemStatusSection(status: $viewModel.status)
            }
            .navigationTitle(item == nil ? "Add Item" : "Edit Item")
            .themedBackground()
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        viewModel.save(item: item, context: modelContext)
                        dismiss()
                    }
                    .disabled(!viewModel.canSave)
                }
            }
            #if !targetEnvironment(macCatalyst)
            .sheet(isPresented: $showingCamera) {
                CameraPickerView { image in
                    if addsAttachments {
                        if let data = ImageHelper.downscaled(image, maxDimension: ImageHelper.attachmentDimension) {
                            viewModel.addAttachment(.photo, data: data)
                        }
                    } else if let data = ImageHelper.downscaled(image) {
                        viewModel.imageData = data
                    }
                    addsAttachments = false
                }
            }
            #endif
            .fileImporter(
                isPresented: $showingFilePicker,
                allowedContentTypes: [.pdf],
                allowsMultipleSelection: addsAttachments
            ) { result in
                let forAttachments = addsAttachments
                addsAttachments = false
                guard case .success(let urls) = result else { return }
                for url in urls {
                    guard url.startAccessingSecurityScopedResource() else { continue }
                    defer { url.stopAccessingSecurityScopedResource() }
                    guard let data = try? Data(contentsOf: url) else { continue }
                    if forAttachments {
                        let title = url.deletingPathExtension().lastPathComponent
                        viewModel.addAttachment(.document, data: data, title: title)
                    } else {
                        viewModel.pdfData = data
                        // Scanned receipts are often several megabytes; store a smaller copy if possible.
                        Task {
                            if let smaller = await MediaCompressor.smallerPDF(data), viewModel.pdfData == data {
                                viewModel.pdfData = smaller
                            }
                        }
                    }
                }
            }
            .task(id: selectedPhotoItem) {
                guard let item = selectedPhotoItem else { return }
                if let data = try? await item.loadTransferable(type: Data.self),
                   let uiImage = UIImage(data: data),
                   let scaled = ImageHelper.downscaled(uiImage) {
                    viewModel.imageData = scaled
                }
            }
            .alert("Remove Photo?", isPresented: $showingRemoveImageAlert) {
                Button("Remove", role: .destructive) { viewModel.imageData = nil }
                Button("Cancel", role: .cancel) {}
            }
            .sheet(item: $addRelatedSheet) { sheet in
                switch sheet {
                case .room:
                    AddEditRoomView(room: nil, onCreated: { viewModel.selectedRoom = $0 })
                case .brand:
                    AddEditBrandView(brand: nil, onCreated: { viewModel.selectedBrand = $0 })
                case .category:
                    AddEditCategoryView(category: nil, onCreated: { viewModel.selectedCategory = $0 })
                case .owner:
                    AddEditOwnerView(owner: nil, onCreated: { viewModel.selectedOwner = $0 })
                }
            }
        }
    }
}
