//
//  LifeItemListView].swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 29/09/2026.
//

import SwiftUI

struct LifeItemListView: View {
    let viewModel: LifeItemViewModel
    let personalValueViewModel: PersonalValueViewModel
    let reflectionViewModel: ReflectionViewModel
    
    @State var showCreate = false
    @State private var itemToEdit: LifeItem?
    @State private var selectedType: LifeItemType?
    @State private var error: DataError?
    
    var lifeItems: [LifeItem] {
        viewModel.lifeItems
    }
    
    // okay for small dataset
    var filteredLifeItems: [LifeItem] {
        guard let selectedType else {
            return lifeItems
        }

        return lifeItems.filter {
            $0.type == selectedType
        }
    }
    
    init(viewModel: LifeItemViewModel, personalValueViewModel: PersonalValueViewModel, reflectionViewModel: ReflectionViewModel) {
        self.viewModel = viewModel
        self.personalValueViewModel = personalValueViewModel
        self.reflectionViewModel = reflectionViewModel
    }
    
    var body: some View {
        NavigationStack {
            List(filteredLifeItems, id: \.id) { lifeItem in
                HStack {
                    NavigationLink {
                        LifeItemDetailView(
                            lifeItem: lifeItem,
                            viewModel: viewModel,
                            personalValueViewModel: personalValueViewModel,
                            reflectionViewModel: reflectionViewModel
                        )
                    } label: {
                        HStack {
                            VStack(alignment: .leading) {
                                Text(lifeItem.title)
                                Text(lifeItem.type.rawValue)
                                    .foregroundStyle(.secondary)
                                Text(lifeItem.occurredAt == nil ? lifeItem.createdAt : lifeItem.occurredAt!, format: .dateTime.day().month().year())
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Button {
                                do {
                                    try viewModel.toggleAchievement(for: lifeItem)
                                } catch {
                                    self.error = error as? DataError
                                }
                            } label: {
                                Image(
                                    systemName: lifeItem.isAchievement
                                        ? "star.fill"
                                        : "star"
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .swipeActions(edge: .trailing) {
                    deleteAction(item: lifeItem)
                }
                .swipeActions(edge: .leading) {
                    editAction(item: lifeItem)
                }
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                            showCreate = true
                    }) {
                        Image(systemName: "plus")
                    }
                }
                ToolbarItem {
                    Menu {
                        Button("All") {
                            selectedType = nil
                        }

                        ForEach(LifeItemType.allCases, id: \.self) { type in
                            Button {
                                selectedType = type
                            } label: {
                                HStack {
                                    Text(type.localizedTitle)

                                    if selectedType == type {
                                        Image(systemName: "checkmark")
                                    }
                                }
                            }
                        }
                    } label: {
                        Image(systemName: selectedType == nil
                            ? "line.3.horizontal.decrease"
                            : "line.3.horizontal.decrease.circle.fill"
                        )
                    }
                }
            }
        }
        .sheet(isPresented: $showCreate) {
            LifeItemCreateView(
                viewModel: viewModel,
                personalValueViewModel: personalValueViewModel
            )
        }
        .sheet(item: $itemToEdit) { item in
            LifeItemEditView(
                lifeItem: item,
                viewModel: viewModel,
                personalValueViewModel: personalValueViewModel,
                reflectionViewModel: reflectionViewModel
            )
        }
        .errorAlert(error: $error)
        .task {
            do {
                try viewModel.loadLifeItems()
            } catch {
                self.error = error as? DataError
            }
        }
    }
    
    private func deleteAction(item: LifeItem) -> some View {
        Button(action: {
            do {
                try viewModel.deleteLifeItem(item)
            } catch {
                self.error = error as? DataError
            }
        }) {
            Image(systemName: "trash")
        }
        .tint(.red)
    }
    
    private func editAction(item: LifeItem) -> some View {
        Button(action: {
            itemToEdit = item
        }) {
            Image(systemName: "pencil")
        }
        .tint(.blue)
    }
}

#Preview {
    LifeItemListView(
        viewModel: PreviewData.lifeItemViewModel,
        personalValueViewModel: PreviewData.personalValueViewModel,
        reflectionViewModel: PreviewData.reflectionViewModel
    )
}
