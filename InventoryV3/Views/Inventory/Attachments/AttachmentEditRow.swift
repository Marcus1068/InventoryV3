//
//  AttachmentEditRow.swift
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

import SwiftUI

/// An attachment in the edit form: its picture, a title to type and a button to remove it.
struct AttachmentEditRow: View {
    @Binding var draft: AttachmentDraft
    let onRemove: () -> Void

    var body: some View {
        HStack {
            AttachmentThumbnail(data: draft.data, kind: draft.kind)
            TextField("Title", text: $draft.title, prompt: Text(draft.kind.title))
            Button("Remove", systemImage: "minus.circle.fill", role: .destructive, action: onRemove)
                .labelStyle(.iconOnly)
                .buttonStyle(.borderless)
                .foregroundStyle(.red)
        }
    }
}
