//
//  ValueEditView.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 02/10/2026.
//

import SwiftUI

struct ValueEditView: View {
    @Environment(\.dismiss) private var dismiss
    @Bindable var value: Value
    
    let viewModel: ValueViewModel
    
    @State private var name: String
    @State private var details: String
    @State private var archivedAt: Date?
    
    init(value: Value, viewModel: ValueViewModel) {
        self.value = value
        self.viewModel = viewModel
        
        _name = State(initialValue: value.name)
        _details = State(initialValue: value.details ?? "")
        _archivedAt = State(initialValue: value.archivedAt)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Value") {
                    TextField("Name", text: $value.name)
                    TextField(
                        "Details",
                        text: Binding(
                            get: { value.details ?? ""},
                            set: { value.details = $0.isEmpty ? nil : $0 }
                        )
                    )
                    
                }
                HStack {
                    Text("Archive")
                    Spacer()
                    Button {
                        if value.archivedAt == nil {
                            value.archivedAt = Date()
                        } else {
                            value.archivedAt = nil
                        }
                    } label: {
                        Image(systemName: value.archivedAt != nil ? "archivebox.fill" : "archivebox")
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        value.name = name
                        value.details = details.isEmpty ? nil : details
                        value.archivedAt = archivedAt
                        
                        viewModel.saveValue(value)
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    ValueEditView(
        value: PreviewData.value,
        viewModel: PreviewData.valueViewModel
    )
}
