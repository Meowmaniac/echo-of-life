//
//  PersonalValueDetailView.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 03/10/2026.
//

import SwiftUI

struct PersonalValueDetailView: View {
    @Environment(\.dismiss) private var dismiss
    
    var personalValue: PersonalValue
    let lifeItemViewModel: LifeItemViewModel
    let personalValueViewModel: PersonalValueViewModel
    let reflectionViewModel: ReflectionViewModel
    
    let onEdit: () -> Void
    let onDelete: () -> Void
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {
                if let details = personalValue.details, details != "" {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Details")
                            .font(.headline)
                        
                        Text(details)
                            .font(.body)
                            .foregroundStyle(.secondary)
                    }
                }
                if let archivedAt = personalValue.archivedAt {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Archived at")
                            .font(.headline)
                        
                        Text(archivedAt.formatted(date: .numeric, time: .shortened))
                            .font(.body)
                            .foregroundStyle(.secondary)
                    }
                }
                if !personalValue.lifeItems.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Life Items")
                            .font(.headline)
                        ScrollView {
                            VStack(alignment: .leading, spacing: 8) {
                                ForEach(personalValue.lifeItems, id: \.id) { item in
                                    NavigationLink {
                                            LifeItemDetailView(
                                                lifeItem: item,
                                                viewModel: lifeItemViewModel,
                                                personalValueViewModel: personalValueViewModel,
                                                reflectionViewModel: reflectionViewModel
                                            )
                                        } label: {
                                            HStack {
                                                Text(item.title)

                                                Spacer()

                                                if item.isAchievement {
                                                    Image(systemName: "star.fill")
                                                        .foregroundStyle(.yellow)
                                                }
                                            }
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 8)
                                            .background(.secondary.opacity(0.1))
                                            .clipShape(RoundedRectangle(cornerRadius: 8))
                                            .contentShape(Rectangle())
                                        }
                                        .buttonStyle(.plain)
                                }
                            }
                        }
                    }
                }
                Spacer()
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .navigationTitle(personalValue.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        onEdit()
                    } label: {
                        Image(systemName: "pencil")
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button(role: .destructive) {
                        onDelete()
                        dismiss()
                    } label: {
                        Image(systemName: "trash")
                    }
                }
            }
        }
    }
}

#Preview {
    PersonalValueDetailView(
        personalValue: PreviewData.personalValue,
        lifeItemViewModel: PreviewData.lifeItemViewModel,
        personalValueViewModel: PreviewData.personalValueViewModel,
        reflectionViewModel: PreviewData.reflectionViewModel,
        onEdit: {},
        onDelete: {}
    )
}
