//
//  PersonalValueEditView.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 02/10/2026.
//

import SwiftUI

struct PersonalValueEditView: View {
    @Environment(\.dismiss) private var dismiss
    let personalValue: PersonalValue
    
    let viewModel: PersonalValueViewModel
    
    @State private var name: String
    @State private var details: String
    @State private var archivedAt: Date?
    @State private var error: DataError?
    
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
                    TextField("Name", text: $name)
                    TextField("Details", text: $details)
                }
                HStack {
                    Text("Archive")
                    Spacer()
                    Button {
                        archivedAt = archivedAt == nil ? Date() : nil
                    } label: {
                        Image(systemName: archivedAt != nil ? "archivebox.fill" : "archivebox")
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        personalValue.name = name
                        personalValue.details = details.isEmpty ? nil : details
                        personalValue.archivedAt = archivedAt
                        
                        do {
                            try viewModel.savePersonalValue(personalValue)
                            dismiss()
                        } catch {
                            self.error = error as? DataError
                        }
                    }
                }
            }
            .errorAlert(error: $error)
        }
    }
}

#Preview {
    PersonalValueEditView(
        personalValue: PreviewData.personalValue,
        viewModel: PreviewData.personalValueViewModel
    )
}
