//
//  PersonalValueEditView.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 02/10/2026.
//

import SwiftUI

struct PersonalValueEditView: View {
    @Environment(\.dismiss) private var dismiss
    @Bindable var personalValue: PersonalValue
    
    let viewModel: PersonalValueViewModel
    
    @State private var name: String
    @State private var details: String
    @State private var archivedAt: Date?
    
    init(personalValue: PersonalValue, viewModel: PersonalValueViewModel) {
        self.personalValue = personalValue
        self.viewModel = viewModel
        
        _name = State(initialValue: personalValue.name)
        _details = State(initialValue: personalValue.details ?? "")
        _archivedAt = State(initialValue: personalValue.archivedAt)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Value") {
                    TextField("Name", text: $personalValue.name)
                    TextField(
                        "Details",
                        text: Binding(
                            get: { personalValue.details ?? ""},
                            set: { personalValue.details = $0.isEmpty ? nil : $0 }
                        )
                    )
                    
                }
                HStack {
                    Text("Archive")
                    Spacer()
                    Button {
                        if personalValue.archivedAt == nil {
                            personalValue.archivedAt = Date()
                        } else {
                            personalValue.archivedAt = nil
                        }
                    } label: {
                        Image(systemName: personalValue.archivedAt != nil ? "archivebox.fill" : "archivebox")
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        personalValue.name = name
                        personalValue.details = details.isEmpty ? nil : details
                        personalValue.archivedAt = archivedAt
                        
                        viewModel.savePersonalValue(personalValue)
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    PersonalValueEditView(
        personalValue: PreviewData.personalValue,
        viewModel: PreviewData.personalValueViewModel
    )
}
