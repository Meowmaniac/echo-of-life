//
//  ReflectionViewModel.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 21/10/2026.
//

import Foundation

@Observable
final class ReflectionViewModel {
    private let repository: ReflectionRepository

    private(set) var reflections: [Reflection] = []
    var errorMessage: String?

    init(repository: ReflectionRepository) {
        self.repository = repository
    }

    func loadReflections() {
        do {
            errorMessage = nil
            reflections = try repository.fetchAll()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func lifeItemReflections(for lifeItem: LifeItem) -> [Reflection] {
        reflections.filter { $0.lifeItem?.id == lifeItem.id }
    }

    func saveReflection(_ reflection: Reflection) {
        do {
            errorMessage = nil
            try repository.save(reflection)
            loadReflections()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func deleteReflection(_ reflection: Reflection) {
        do {
            errorMessage = nil
            try repository.delete(reflection)
            loadReflections()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
