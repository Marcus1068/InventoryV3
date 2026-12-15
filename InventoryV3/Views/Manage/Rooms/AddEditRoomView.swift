//
//  AddEditRoomView.swift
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
import PhotosUI

struct AddEditRoomView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    let room: Room?
    var onCreated: ((Room) -> Void)?

    @State private var name: String
    @State private var sfSymbol: String
    @State private var symbolColor: String?
    @State private var photoData: Data?
    @State private var selectedPhotoItem: PhotosPickerItem?
    @State private var showingCamera = false

    @Query(sort: \Room.name) private var existingRooms: [Room]

    private var isDuplicate: Bool {
        NameMatching.isDuplicate(name, among: existingRooms, excluding: room)
    }

    private var canSave: Bool {
        NameMatching.canSave(name, among: existingRooms, excluding: room)
    }

    init(room: Room?, onCreated: ((Room) -> Void)? = nil) {
        self.room = room
        self.onCreated = onCreated
        _name = State(initialValue: room?.name ?? "")
        _sfSymbol = State(initialValue: room?.sfSymbol ?? "house")
        _symbolColor = State(initialValue: room?.symbolColor)
        _photoData = State(initialValue: room?.photoData)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Details") {
                    TextField("Name", text: $name)
                    if isDuplicate {
                        Text("A room with this name already exists.")
                            .font(.caption)
                            .foregroundStyle(.red)
                    }
                    NavigationLink {
                        SFSymbolPicker(selection: $sfSymbol, color: $symbolColor, context: .room)
                    } label: {
                        HStack {
                            Text("Symbol")
                            Spacer()
                            Image(systemName: SystemSymbol.name(sfSymbol, fallback: "house"))
                                .foregroundStyle(
                                    SymbolColor.color(named: symbolColor).map { AnyShapeStyle($0) }
                                        ?? AnyShapeStyle(.secondary)
                                )
                        }
                    }
                }

                Section("Photo") {
                    if let data = photoData, let uiImage = UIImage(data: data) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFit()
                            .frame(maxHeight: 160)
                            .clipShape(.rect(cornerRadius: 8))
                        Button("Remove Photo", role: .destructive) {
                            photoData = nil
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
            .navigationTitle(room == nil ? "Add Room" : "Edit Room")
            .themedBackground()
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }
                        .disabled(!canSave)
                }
            }
            #if !targetEnvironment(macCatalyst)
            .sheet(isPresented: $showingCamera) {
                CameraPickerView { image in
                    photoData = ImageHelper.downscaled(image)
                }
            }
            #endif
            .task(id: selectedPhotoItem) {
                guard let item = selectedPhotoItem else { return }
                if let data = try? await item.loadTransferable(type: Data.self),
                   let uiImage = UIImage(data: data),
                   let scaled = ImageHelper.downscaled(uiImage) {
                    photoData = scaled
                }
            }
        }
    }

    private func save() {
        if let room {
            room.name = NameMatching.cleaned(name)
            room.sfSymbol = sfSymbol
            room.symbolColor = symbolColor
            room.photoData = photoData
        } else {
            let newRoom = Room()
            newRoom.name = NameMatching.cleaned(name)
            newRoom.sfSymbol = sfSymbol
            newRoom.symbolColor = symbolColor
            newRoom.photoData = photoData
            modelContext.insert(newRoom)
            onCreated?(newRoom)
        }
        dismiss()
    }
}
