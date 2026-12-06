//
//  LifeItemViewModel.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 29/09/2026.
//

import Foundation
import SwiftData

@Observable
final class LifeItemViewModel {
    private let repository: LifeItemRepository
    var items: [LifeItem] = []
    var errorMessage: String?
    
    init(repository: LifeItemRepository) {
        self.repository = repository
    }
    
    func loadLifeItems() {
        do {
            errorMessage = nil
            items = try repository.fetchAll()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func saveLifeItem(_ item: LifeItem) {
        do {
            errorMessage = nil
            try repository.save(item)
            loadLifeItems()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func deleteLifeItem(_ item: LifeItem) {
        do {
            errorMessage = nil
            try repository.delete(item)
            loadLifeItems()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
//    @discardableResult
//    func deleteLifeItem(_ item: LifeItem) -> Bool {
//        do {
//            errorMessage = nil
//            try repository.delete(item)
//            loadLifeItems()
//            return errorMessage == nil
//        } catch {
//            errorMessage = error.localizedDescription
//            return false
//        }
//    }
    
    func toggleAchievement(for item: LifeItem) {
        do {
            errorMessage = nil
            item.isAchievement.toggle()
            try repository.save(item)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
