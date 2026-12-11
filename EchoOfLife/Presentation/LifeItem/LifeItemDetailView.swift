//
//  LifeItemDetailView.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 29/09/2026.
//

import SwiftUI

struct LifeItemDetailView: View {
    @Environment(\.dismiss) private var dismiss
    let lifeItem: LifeItem
    let viewModel: LifeItemViewModel
    let personalValueViewModel: PersonalValueViewModel
    let reflectionViewModel: ReflectionViewModel
    
    @State private var isShowingEdit = false
    @State private var isShowingDeleteConfirmation = false
    
    @State private var reflectionToEdit: Reflection?
    @State private var error: DataError?
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if let details = lifeItem.details {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Details")
                            .font(.headline)
                        
                        Text(details)
                            .font(.body)
                            .foregroundStyle(.secondary)
                    }
                }
                HStack(spacing: 8) {
                    Image(systemName: "diamond")
                    Text(lifeItem.type.rawValue.capitalized)
                }
                VStack(alignment: .leading, spacing: 12) {
                    Text("Information")
                        .font(.headline)
                    
                    HStack {
                        Label("Created", systemImage: "calendar")
                        
                        Spacer()
                        
                        Text(lifeItem.createdAt, format: .dateTime.day().month().year())
                            .foregroundStyle(.secondary)
                    }
                    if let occurredAt = lifeItem.occurredAt {
                        HStack {
                            Label("Occurred", systemImage: "checkmark.circle")
                            
                            Spacer()
                            
                            Text(occurredAt, format: .dateTime.day().month().year())
                                .foregroundStyle(.secondary)
                        }
                    }
                    
                    if lifeItem.isAchievement {
                        Label("Achievement", systemImage: "star.fill")
                    }
                }
                VStack(alignment: .leading, spacing: 12) {
                    if !lifeItem.personalValues.isEmpty {
                        Text("Values")
                            .font(.headline)
                        
                        ForEach(lifeItem.personalValues, id: \.id) { personalValue in
                            Text(personalValue.name)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(.secondary.opacity(0.15))
                                .clipShape(Capsule())
                        }
                    }
                }
                VStack(alignment: .leading, spacing: 12) {
                    Text("Reflections")
                        .font(.headline)
                    
                    if reflectionViewModel.lifeItemReflections(for: lifeItem).isEmpty {
                        Text("No reflections yet")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(reflectionViewModel.lifeItemReflections(for: lifeItem), id: \.id) { reflection in
                            NavigationLink {
                                ReflectionDetailView(
                                    reflection: reflection,
                                    viewModel: reflectionViewModel,
                                    onEdit: {
                                        reflectionToEdit = reflection
                                    }
                                )
                            } label: {
                                VStack(alignment: .leading, spacing: 6) {
                                    Text(
                                        reflection.createdAt,
                                        format: .dateTime.day().month().year()
                                    )
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    
                                    Text(reflection.text)
                                        .lineLimit(2)
                                        .foregroundStyle(.primary)
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(12)
                                .background(.secondary.opacity(0.1))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                .contentShape(RoundedRectangle(cornerRadius: 12))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
            .padding()
            .navigationTitle(lifeItem.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        isShowingEdit = true
                    } label: {
                        Image(systemName: "pencil")
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button(role: .destructive) {
                        isShowingDeleteConfirmation = true
                    } label: {
                        Image(systemName: "trash")
                    }
                }
            }
            .sheet(isPresented: $isShowingEdit) {
                LifeItemEditView(
                    lifeItem: lifeItem,
                    viewModel: viewModel,
                    personalValueViewModel: personalValueViewModel,
                    reflectionViewModel: reflectionViewModel
                )
            }
            .confirmationDialog(
                "Delete this life item?",
                isPresented: $isShowingDeleteConfirmation,
                titleVisibility: .visible
            ) {
                Button("Delete", role: .destructive) {
                    do {
                        try viewModel.deleteLifeItem(lifeItem)
                        dismiss()
                    } catch {
                        self.error = error as? DataError
                    }
                }
            }
            .sheet(item: $reflectionToEdit) { reflection in
                ReflectionEditView(viewModel: reflectionViewModel, reflection: reflection)
            }
            .errorAlert(error: $error)
            .task {
                do {
                    try reflectionViewModel.loadReflections()
                } catch {
                    self.error = error as? DataError
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        LifeItemDetailView(
            lifeItem: PreviewData.lifeItem,
            viewModel: PreviewData.lifeItemViewModel,
            personalValueViewModel: PreviewData.personalValueViewModel,
            reflectionViewModel: PreviewData.reflectionViewModel
        )
    }
}
