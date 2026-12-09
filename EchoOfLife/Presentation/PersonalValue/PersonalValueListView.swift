//
//  PersonalValueListView.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 02/10/2026.
//

import SwiftUI

struct PersonalValueListView: View {
    let viewModel: PersonalValueViewModel
    let lifeItemViewModel: LifeItemViewModel
    let reflectionViewModel: ReflectionViewModel
    
    @State var showCreate: Bool = false
    @State var personalValueToEdit: PersonalValue?
    @State private var showArchived: Bool = false
    
    private var personalValues: [PersonalValue] {
        viewModel.personalValues
    }
    
    var filteredPersonalValues: [PersonalValue] {
        if showArchived {
            return personalValues.filter {
                $0.archivedAt != nil
            }
        } else {
            return personalValues.filter {
                $0.archivedAt == nil
            }
        }
    }
    
    var body: some View {
        NavigationStack {
            List(filteredPersonalValues, id: \.id) { personalValue in
                NavigationLink {
                    PersonalValueDetailView(
                        personalValue: personalValue,
                        lifeItemViewModel: lifeItemViewModel,
                        personalValueViewModel: viewModel,
                        reflectionViewModel: reflectionViewModel,
                        onEdit: { personalValueToEdit = personalValue },
                        onDelete: { viewModel.deletePersonalValue(personalValue) }
                    )
                } label: {
                    Text(personalValue.name)
                }
                .swipeActions(edge: .trailing) {
                    Button {
                        viewModel.deletePersonalValue(personalValue)
                    } label: {
                        Image(systemName: "trash")
                    }
                    .tint(.red)
                }
                .swipeActions(edge: .leading) {
                    Button {
                        personalValueToEdit = personalValue
                    } label: {
                        Image(systemName: "pencil")
                    }
                    .tint(.blue)
                }
            }
            .navigationTitle("Values")
            .toolbar {
                ToolbarItem {
                    Button {
                        showArchived.toggle()
                    } label: {
                        Image(systemName: showArchived ? "archivebox.circle.fill" : "archivebox.circle")
                    }
                }
                ToolbarItem {
                    Button {
                        showCreate = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showCreate) {
                PersonalValueCreateView { newPersonalValue in
                    viewModel.savePersonalValue(newPersonalValue)
                }
            }
            .sheet(item: $personalValueToEdit) { personalValue in
                PersonalValueEditView(personalValue: personalValue, viewModel: viewModel)
            }
            .task {
                viewModel.loadPersonalValues()
            }
        }
    }
}

#Preview {
    PersonalValueListView(
        viewModel: PreviewData.personalValueViewModel,
        lifeItemViewModel: PreviewData.lifeItemViewModel,
        reflectionViewModel: PreviewData.reflectionViewModel
    )
}
