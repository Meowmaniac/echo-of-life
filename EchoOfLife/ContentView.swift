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
    @State private var personalValueViewModel: PersonalValueViewModel

    init(lifeItemRepository: LifeItemRepository, reflectionRepository: ReflectionRepository, personalValueRepository: PersonalValueRepository) {
        _lifeItemViewModel = State(
            initialValue: LifeItemViewModel(repository: lifeItemRepository)
        )
        _reflectionViewModel = State(
            initialValue: ReflectionViewModel(repository: reflectionRepository)
        )
        _personalValueViewModel = State(
            initialValue: PersonalValueViewModel(repository: personalValueRepository)
        )
    }
    
    var body: some View {
        TabView {
            LifeItemListView(viewModel: lifeItemViewModel, personalValueViewModel: personalValueViewModel, reflectionViewModel: reflectionViewModel)
                .tabItem {
                    Label("Life", systemImage: "circle.grid.2x2")
                }
            PersonalValueListView(viewModel: personalValueViewModel, lifeItemViewModel: lifeItemViewModel, reflectionViewModel: reflectionViewModel)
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
        personalValueRepository: PreviewData.personalValueRepository
    )
}
