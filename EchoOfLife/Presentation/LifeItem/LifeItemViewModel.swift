//
//  LifeItemViewModel.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 29/09/2026.
//

import Foundation

@Observable
final class LifeItemViewModel {
    private let repository: LifeItemRepository
    var lifeItems: [LifeItem] = []
    var errorMessage: String?
    
    init(repository: LifeItemRepository) {
        self.repository = repository
    }
    
    func loadLifeItems() {
        do {
            errorMessage = nil
            lifeItems = try repository.fetchAll()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func saveLifeItem(_ lifeItem: LifeItem) {
        do {
            errorMessage = nil
            try repository.save(lifeItem)
            loadLifeItems()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func deleteLifeItem(_ lifeItem: LifeItem) {
        do {
            errorMessage = nil
            try repository.delete(lifeItem)
            loadLifeItems()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func toggleAchievement(for lifeItem: LifeItem) {
        do {
            errorMessage = nil
            lifeItem.isAchievement.toggle()
            try repository.save(lifeItem)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
