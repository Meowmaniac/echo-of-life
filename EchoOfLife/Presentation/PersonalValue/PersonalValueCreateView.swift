//
//  PersonalValueCreateView.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 02/10/2026.
//

import SwiftUI

struct PersonalValueCreateView: View {
    @Environment(\.dismiss) private var dismiss
    
    @State private var name: String = ""
    @State private var details: String = ""
    @State private var error: DataError?
    
    let viewModel: PersonalValueViewModel
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Value") {
                    TextField("Name", text: $name)
                    TextField("Details", text: $details)
                }
            }
            .navigationTitle("New Value")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let personalValue = PersonalValue(name: name, details: details)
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
    PersonalValueCreateView(viewModel: PreviewData.personalValueViewModel)
}
