//
//  LifeItemEditView.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 29/09/2026.
//

import SwiftUI
import SwiftData

struct LifeItemEditView: View {
    @Environment(\.dismiss) private var dismiss

    @Bindable var lifeItem: LifeItem
    let viewModel: LifeItemViewModel
    let valueViewModel: ValueViewModel
    let reflectionViewModel: ReflectionViewModel

    @State private var isOccured = false
    @State private var dateOccurred = Date()

    @State private var reflectionText = ""
    @State private var reflectionToEdit: Reflection?
    @State private var isShowingReflectionEdit = false

    private var values: [Value] {
        valueViewModel.activeValues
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
                    Toggle("Occured", isOn: $isOccured)
                    if isOccured {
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
                        ForEach(values, id: \.id) { value in
                            Button {
                                toggleValue(value)
                            } label: {
                                HStack {
                                    Text(value.name)

                                    if lifeItem.values.contains(where: { $0.id == value.id }) {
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
                    
                    if !lifeItem.values.isEmpty {
                        LazyVGrid(
                            columns: [
                                GridItem(.adaptive(minimum: 80), spacing: 8)
                            ],
                            alignment: .leading,
                            spacing: 8
                        ) {
                            ForEach(lifeItem.values, id: \.id) { value in
                                Text(value.name)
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
                valueViewModel.loadActiveValues()
                reflectionViewModel.loadReflections()
            }
        }
    }
    
    private func toggleValue(_ value: Value) {
        if let index = lifeItem.values.firstIndex(where: { $0.id == value.id }) {
            lifeItem.values.remove(at: index)
        } else {
            lifeItem.values.append(value)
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
    let context = PreviewData.container.mainContext

    LifeItemEditView(
        lifeItem:
            LifeItem(
                id: UUID(),
                type: .dream,
                title: "Travel to Japan",
                details: "Onsen, ramen, hentai, drift cars. Get IDP license in Ukraine. Visit Akihabara. Cherry blossom season. Trip to Kyoto. Sailor Moon museum. sumimasen, arigatou gozaimasu, doko desu ka, ikura desu ka",
                createdAt: Calendar.current.date(
                    from: DateComponents(
                        year: 2026,
                        month: 9,
                        day: 29,
                        hour: 14,
                        minute: 30
                    )
                )!,
                isAchievement: false
            ),
        viewModel: LifeItemViewModel(
            repository: SwiftDataLifeItemRepository(modelContext: context)
        ),
        valueViewModel: ValueViewModel(
            repository: SwiftDataValueRepository(modelContext: context)
        ),
        reflectionViewModel: ReflectionViewModel(
            repository: SwiftDataReflectionRepository(modelContext: context)
        )
    )
    .modelContainer(PreviewData.container)
}
