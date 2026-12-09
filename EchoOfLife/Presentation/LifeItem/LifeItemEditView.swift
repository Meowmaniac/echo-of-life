//
//  LifeItemEditView.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 29/09/2026.
//

import SwiftUI

struct LifeItemEditView: View {
    @Environment(\.dismiss) private var dismiss

    @Bindable var lifeItem: LifeItem
    let viewModel: LifeItemViewModel
    let personalValueViewModel: PersonalValueViewModel
    let reflectionViewModel: ReflectionViewModel

    @State private var reflectionText = ""
    @State private var reflectionToEdit: Reflection?
    @State private var isShowingReflectionEdit = false

    private var personalValues: [PersonalValue] {
        personalValueViewModel.activePersonalValues
    }

    private var linkedReflections: [Reflection] {
        reflectionViewModel.reflections.filter { $0.lifeItem?.id == lifeItem.id }
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Life Item") {
                    TextField("Title", text: $lifeItem.title)
                    
                    TextField(
                        "Details",
                        text: Binding(
                            get: { lifeItem.details ?? "" },
                            set: { lifeItem.details = $0.isEmpty ? nil : $0 }
                        ),
                        axis: .vertical
                    )
                    
                    Picker("Type", selection: $lifeItem.type) {
                        ForEach(
                            [
                                LifeItemType.desire,
                                .dream,
                                .experience,
                                .challenge
                            ],
                            id: \.self
                        ) { type in
                            Text(type.rawValue.capitalized)
                                .tag(type)
                        }
                    }
                    
                    Toggle(
                        "Achievement",
                        isOn: $lifeItem.isAchievement
                    )
                    Toggle("Occurred", isOn: Binding(
                        get: { lifeItem.occurredAt != nil },
                        set: { lifeItem.occurredAt = $0 ? (lifeItem.occurredAt ?? Date()) : nil }
                    ))
                    if lifeItem.occurredAt != nil {
                        DatePicker(
                            "Date",
                            selection: Binding(
                                get: { lifeItem.occurredAt ?? Date() },
                                set: { lifeItem.occurredAt = $0 }
                            ),
                            displayedComponents: .date
                        )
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

                                    if lifeItem.personalValues.contains(where: { $0.id == personalValue.id }) {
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
                    
                    if !lifeItem.personalValues.isEmpty {
                        LazyVGrid(
                            columns: [
                                GridItem(.adaptive(minimum: 80), spacing: 8)
                            ],
                            alignment: .leading,
                            spacing: 8
                        ) {
                            ForEach(lifeItem.personalValues, id: \.id) { personalValue in
                                Text(personalValue.name)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 6)
                                    .background(.secondary.opacity(0.15))
                                    .clipShape(Capsule())
                            }
                        }
                    }
                }
                Section("Reflections") {
                    HStack(alignment: .bottom, spacing: 12) {
                        TextField(
                            "What are your thoughts about this?",
                            text: $reflectionText,
                            axis: .vertical
                        )
                        .lineLimit(3...6)
                        Button("Add") {
                            addReflection()
                        }
                        .disabled(
                            reflectionText.trimmingCharacters(
                                in: .whitespacesAndNewlines
                            ).isEmpty
                        )
                    }
                }
                
                ForEach(linkedReflections, id: \.id) { reflection in
                    VStack(alignment: .leading, spacing: 6) {
                        Text(
                            reflection.createdAt,
                            format: .dateTime.day().month().year()
                        )
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        
                        Text(reflection.text)
                            .lineLimit(3)
                    }
                    .swipeActions(edge: .leading) {
                        Button {
                            reflectionToEdit = reflection
                            isShowingReflectionEdit = true
                        } label: {
                            Image(systemName: "pencil")
                        }
                        .tint(.blue)
                    }
                    .swipeActions(edge: .trailing) {
                        Button(role: .destructive) {
                            deleteReflection(reflection)
                        } label: {
                            Image(systemName: "trash")
                        }
                        .tint(.red)
                    }
                }
            }
            .navigationTitle("Edit Life Item")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        viewModel.saveLifeItem(lifeItem)

                        if viewModel.errorMessage == nil {
                            dismiss()
                        }
                    }
                }
            }
            .task {
                personalValueViewModel.loadActivePersonalValues()
                reflectionViewModel.loadReflections()
            }
        }
    }
    
    private func togglePersonalValue(_ personalValue: PersonalValue) {
        if let index = lifeItem.personalValues.firstIndex(where: { $0.id == personalValue.id }) {
            lifeItem.personalValues.remove(at: index)
        } else {
            lifeItem.personalValues.append(personalValue)
        }
    }
    
    private func addReflection() {
        let text = reflectionText.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !text.isEmpty else { return }

        reflectionViewModel.saveReflection(
            Reflection(text: text, lifeItem: lifeItem)
        )

        if reflectionViewModel.errorMessage == nil {
            reflectionText = ""
        }
    }

    private func deleteReflection(_ reflection: Reflection) {
        reflectionViewModel.deleteReflection(reflection)
    }
}

#Preview {
    LifeItemEditView(
        lifeItem: PreviewData.lifeItem,
        viewModel: PreviewData.lifeItemViewModel,
        personalValueViewModel: PreviewData.personalValueViewModel,
        reflectionViewModel: PreviewData.reflectionViewModel
    )
}
