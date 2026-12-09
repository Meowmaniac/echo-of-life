//
//  ContentView.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 28/09/2026.
//

import SwiftUI

struct ContentView: View {
    let lifeItemRepository: LifeItemRepository
    let reflectionRepository: ReflectionRepository
    let valueRepository: ValueRepository
    
    @State private var lifeItemViewModel: LifeItemViewModel
    @State private var reflectionViewModel: ReflectionViewModel
    @State private var valueViewModel: ValueViewModel

    init(lifeItemRepository: LifeItemRepository, reflectionRepository: ReflectionRepository, valueRepository: ValueRepository) {
        self.lifeItemRepository = lifeItemRepository
        self.reflectionRepository = reflectionRepository
        self.valueRepository = valueRepository
        
        _lifeItemViewModel = State(
            initialValue: LifeItemViewModel(repository: lifeItemRepository)
        )
        _reflectionViewModel = State(
            initialValue: ReflectionViewModel(repository: reflectionRepository)
        )
        _valueViewModel = State(
            initialValue: ValueViewModel(repository: valueRepository)
        )
    }
    
    var body: some View {
        TabView {
            LifeItemListView(viewModel: lifeItemViewModel, valueViewModel: valueViewModel, reflectionViewModel: reflectionViewModel)
                .tabItem {
                    Label("Life", systemImage: "circle.grid.2x2")
                }
            ValueListView(viewModel: valueViewModel, lifeItemViewModel: lifeItemViewModel, reflectionViewModel: reflectionViewModel)
                .tabItem {
                    Label("Values", systemImage: "heart.fill")
                }
            ReflectionListView(viewModel: reflectionViewModel)
                .tabItem {
                    Label("Reflections", systemImage: "pencil.and.outline")
                }
        }
    }
}

#Preview {
    ContentView(
        lifeItemRepository: PreviewData.lifeItemRepository,
        reflectionRepository: PreviewData.reflectionRepository,
        valueRepository: PreviewData.valueRepository
    )
}
