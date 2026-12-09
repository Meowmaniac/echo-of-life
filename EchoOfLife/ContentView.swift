//
//  ContentView.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 28/09/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var lifeItemViewModel: LifeItemViewModel
    @State private var reflectionViewModel: ReflectionViewModel
    @State private var valueViewModel: ValueViewModel

    init(lifeItemRepository: LifeItemRepository, reflectionRepository: ReflectionRepository, valueRepository: ValueRepository) {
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
