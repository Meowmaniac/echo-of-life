//
//  PersonalValueViewModel.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 21/10/2026.
//

import Foundation

@Observable
final class PersonalValueViewModel {
    private let repository: PersonalValueRepository

    private(set) var personalValues: [PersonalValue] = []
    /// Non-archived personal values sorted by name, for pickers.
    private(set) var activePersonalValues: [PersonalValue] = []

    init(repository: PersonalValueRepository) {
        self.repository = repository
    }

    func loadPersonalValues() throws {
        do {
            personalValues = try repository.fetchAll()
        } catch {
            throw DataError.loadFailed
        }
    }

    func loadActivePersonalValues() throws {
        do {
            activePersonalValues = try repository.fetchAll()
                .filter { $0.archivedAt == nil }
                .sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
        } catch {
            throw DataError.loadFailed
        }
    }

    func savePersonalValue(_ personalValue: PersonalValue) throws {
        do {
            try repository.save(personalValue)
        } catch {
            throw DataError.saveFailed
        }
        try loadPersonalValues()
        try loadActivePersonalValues()
    }

    func deletePersonalValue(_ personalValue: PersonalValue) throws {
        do {
            try repository.delete(personalValue)
        } catch {
            throw DataError.deleteFailed
        }
        try loadPersonalValues()
        try loadActivePersonalValues()
    }
}
