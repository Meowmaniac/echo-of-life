//
//  CreateView.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 29/09/2026.
//

import SwiftUI

struct LifeItemCreateView: View {
    @Environment(\.dismiss) private var dismiss

    let personalValueViewModel: PersonalValueViewModel
    let reflectionViewModel: ReflectionViewModel

    private var personalValues: [PersonalValue] {
        personalValueViewModel.activePersonalValues
    }

    @State private var title = ""
    @State private var details = ""
    @State private var type: LifeItemType = .experience
    @State private var isAchievement = false
    @State private var isOccurred = false
    @State private var dateOccurred = Date()
    @State private var selectedPersonalValues: [PersonalValue] = []
    @State private var reflectionText = ""

    let onSave: (LifeItem) -> Void

    var body: some View {
        NavigationStack {
            Form {
                Section("Life Item") {
                    TextField("Title", text: $title)

                    TextField(
                        "Details",
                        text: $details,
                        axis: .vertical
                    )

                    Picker("Type", selection: $type) {
                        ForEach(
                            [LifeItemType.desire,
                             .dream,
                             .experience,
                             .challenge],
                            id: \.self
                        ) { type in
                            Text(type.rawValue.capitalized)
                                .tag(type)
                        }
                    }

                    Toggle("Achievement", isOn: $isAchievement)
                    Toggle("Occurred", isOn: $isOccurred)
                    if isOccurred {
                        DatePicker("Date", selection: $dateOccurred, displayedComponents: .date)
                    }
                    
                    
                }
                Section("Values") {
                    Menu {
                        ForEach(personalValues, id: \.id) { personalValue in
                            Button {
                                togglePersonalValue(personalValue)
                            } label: {
                                HStack {
                                    Text(personalValue.name)

                                    if selectedPersonalValues.contains(where: { $0.id == personalValue.id }) {
                                        Image(systemName: "checkmark")
                                    }
                                }
                            }
                        }
                    } label: {
                        HStack {
                            Text("Select Values")
                            Spacer()
                            Image(systemName: "chevron.up.chevron.down")
                                .foregroundStyle(.secondary)
                        }
                    }
                    
                    if !selectedPersonalValues.isEmpty {
                        LazyVGrid(
                            columns: [
                                GridItem(.adaptive(minimum: 80), spacing: 8)
                            ],
                            alignment: .leading,
                            spacing: 8
                        ) {
                            ForEach(selectedPersonalValues, id: \.id) { personalValue in
                                Text(personalValue.name)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 6)
                                    .background(.secondary.opacity(0.15))
                                    .clipShape(Capsule())
                            }
                        }
                    }
                }
                Section("Reflection") {
                    TextField(
                        "What are your thoughts about this?",
                        text: $reflectionText,
                        axis: .vertical
                    )
                    .lineLimit(3...6)
                }
            }
            .navigationTitle("New Life Item")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let item = LifeItem(
                            type: type,
                            title: title,
                            details: details.isEmpty ? nil : details,
                            occurredAt: isOccurred ? dateOccurred : nil,
                            isAchievement: isAchievement,
                            personalValues: selectedPersonalValues
                        )

                        onSave(item)
                        
                        let text = reflectionText.trimmingCharacters(in: .whitespacesAndNewlines)
                        if !text.isEmpty {
                            reflectionViewModel.saveReflection(
                                Reflection(text: text, lifeItem: item)
                            )
                        }

                        dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
            .task {
                personalValueViewModel.loadActivePersonalValues()
            }
        }
    }
    
    private func togglePersonalValue(_ personalValue: PersonalValue) {
        if let index = selectedPersonalValues.firstIndex(where: { $0.id == personalValue.id }) {
            selectedPersonalValues.remove(at: index)
        } else {
            selectedPersonalValues.append(personalValue)
        }
    }
}

#Preview {
    LifeItemCreateView(
        personalValueViewModel: PreviewData.personalValueViewModel,
        reflectionViewModel: PreviewData.reflectionViewModel,
        onSave: { _ in }
    )
}
