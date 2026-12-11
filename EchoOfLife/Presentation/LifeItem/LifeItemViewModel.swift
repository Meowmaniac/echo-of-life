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
    
    /// Saves a new life item together with its first reflection, if there is one.
    /// Returns `false` if saving failed.
    func createLifeItem(_ lifeItem: LifeItem, reflectionText: String) -> Bool {
        let text = reflectionText.trimmingCharacters(in: .whitespacesAndNewlines)
        if !text.isEmpty {
            lifeItem.reflections.append(Reflection(text: text))
        }
        
        do {
            errorMessage = nil
            try repository.save(lifeItem)
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
        
        loadLifeItems()
        return true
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
