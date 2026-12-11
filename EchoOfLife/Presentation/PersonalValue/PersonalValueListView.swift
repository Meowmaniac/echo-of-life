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
    @State private var error: DataError?
    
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
                        onEdit: { personalValueToEdit = personalValue }
                    )
                } label: {
                    Text(personalValue.name)
                }
                .swipeActions(edge: .trailing) {
                    Button {
                        do {
                            try viewModel.deletePersonalValue(personalValue)
                        } catch {
                            self.error = error as? DataError
                        }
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
                PersonalValueCreateView(viewModel: viewModel)
            }
            .sheet(item: $personalValueToEdit) { personalValue in
                PersonalValueEditView(personalValue: personalValue, viewModel: viewModel)
            }
            .errorAlert(error: $error)
            .task {
                do {
                    try viewModel.loadPersonalValues()
                } catch {
                    self.error = error as? DataError
                }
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
