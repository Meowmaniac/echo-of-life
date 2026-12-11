//
//  ReflectionListView.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 15/10/2026.
//

import SwiftUI

struct ReflectionListView: View {
    let viewModel: ReflectionViewModel
    
    @State private var showCreate: Bool = false
    @State private var reflectionToEdit: Reflection?
    @State private var error: DataError?
    
    private var reflections: [Reflection] {
        viewModel.reflections
    }
    
    private var sortedReflections: [Reflection] {
        reflections.sorted { $0.sortDate > $1.sortDate }
    }
    
    var body: some View {
        NavigationStack {
            List(sortedReflections, id: \.id) { reflection in
                NavigationLink {
                    ReflectionDetailView(
                        reflection: reflection,
                        viewModel: viewModel,
                        onEdit: { reflectionToEdit = reflection }
                    )
                } label : {
                    VStack(alignment: .leading, spacing: 8) {
                        Text((reflection.periodStart ?? reflection.createdAt).formatted(date: .numeric, time: .omitted))
                            .font(.body)
                            .foregroundStyle(.secondary)
                        Text(reflection.text)
                            .lineLimit(1)
                            .truncationMode(.tail)
                    }
                }
                .swipeActions(edge: .trailing) {
                    Button {
                        do {
                            try viewModel.deleteReflection(reflection)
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
                        reflectionToEdit = reflection
                    } label: {
                        Image(systemName: "pencil")
                    }
                    .tint(.blue)
                }
                    
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showCreate = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showCreate) {
                ReflectionCreateView(viewModel: viewModel)
            }
            .sheet(item: $reflectionToEdit) { reflection in
                ReflectionEditView(viewModel: viewModel, reflection: reflection)
            }
            .errorAlert(error: $error)
            .task {
                do {
                    try viewModel.loadReflections()
                } catch {
                    self.error = error as? DataError
                }
            }
        }
    }
}

#Preview {
    ReflectionListView(viewModel: PreviewData.reflectionViewModel)
}
