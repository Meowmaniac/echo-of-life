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

    init(repository: ReflectionRepository) {
        self.repository = repository
    }

    func loadReflections() throws {
        do {
            reflections = try repository.fetchAll()
        } catch {
            throw DataError.loadFailed
        }
    }

    func lifeItemReflections(for lifeItem: LifeItem) -> [Reflection] {
        reflections.filter { $0.lifeItem?.id == lifeItem.id }
    }

    func saveReflection(_ reflection: Reflection) throws {
        do {
            try repository.save(reflection)
        } catch {
            throw DataError.saveFailed
        }
        try loadReflections()
    }

    func deleteReflection(_ reflection: Reflection) throws {
        do {
            try repository.delete(reflection)
        } catch {
            throw DataError.deleteFailed
        }
        try loadReflections()
    }
}
