//
//  ValueListView.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 02/10/2026.
//

import SwiftUI

struct ValueListView: View {
    let viewModel: ValueViewModel
    let lifeItemViewModel: LifeItemViewModel
    let reflectionViewModel: ReflectionViewModel
    
    @State var showCreate: Bool = false
    @State var valueToEdit: Value?
    @State private var showArchived: Bool = false
    
    private var values: [Value] {
        viewModel.values
    }
    
    var filteredValues: [Value] {
        if showArchived {
            return values.filter {
                $0.archivedAt != nil
            }
        } else {
            return values.filter {
                $0.archivedAt == nil
            }
        }
    }
    
    var body: some View {
        NavigationStack {
            List(filteredValues, id: \.id) { value in
                NavigationLink {
                    ValueDetailView(
                        value: value,
                        lifeItemViewModel: lifeItemViewModel,
                        valueViewModel: viewModel,
                        reflectionViewModel: reflectionViewModel,
                        onEdit: { valueToEdit = value },
                        onDelete: { viewModel.deleteValue(value) }
                    )
                } label: {
                    Text(value.name)
                }
                .swipeActions(edge: .trailing) {
                    Button {
                        viewModel.deleteValue(value)
                    } label: {
                        Image(systemName: "trash")
                    }
                    .tint(.red)
                }
                .swipeActions(edge: .leading) {
                    Button {
                        valueToEdit = value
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
                ValueCreateView { newValue in
                    viewModel.saveValue(newValue)
                }
            }
            .sheet(item: $valueToEdit) { value in
                ValueEditView(value: value, viewModel: viewModel)
            }
            .task {
                viewModel.loadValues()
            }
        }
    }
}

#Preview {
    ValueListView(
        viewModel: PreviewData.valueViewModel,
        lifeItemViewModel: PreviewData.lifeItemViewModel,
        reflectionViewModel: PreviewData.reflectionViewModel
    )
}
