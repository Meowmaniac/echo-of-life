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
    
    init(repository: LifeItemRepository) {
        self.repository = repository
    }
    
    func loadLifeItems() throws {
        do {
            lifeItems = try repository.fetchAll()
        } catch {
            throw DataError.loadFailed
        }
    }
    
    func saveLifeItem(_ lifeItem: LifeItem) throws {
        do {
            try repository.save(lifeItem)
        } catch {
            throw DataError.saveFailed
        }
        try loadLifeItems()
    }
    
    /// Saves a new life item together with its first reflection, if there is one.
    func createLifeItem(_ lifeItem: LifeItem, reflectionText: String) throws {
        let text = reflectionText.trimmingCharacters(in: .whitespacesAndNewlines)
        if !text.isEmpty {
            lifeItem.reflections.append(Reflection(text: text))
        }
        
        try saveLifeItem(lifeItem)
    }
    
    func deleteLifeItem(_ lifeItem: LifeItem) throws {
        do {
            try repository.delete(lifeItem)
        } catch {
            throw DataError.deleteFailed
        }
        try loadLifeItems()
    }
    
    func toggleAchievement(for lifeItem: LifeItem) throws {
        lifeItem.isAchievement.toggle()
        
        do {
            try repository.save(lifeItem)
        } catch {
            lifeItem.isAchievement.toggle()
            throw DataError.saveFailed
        }
    }
}
