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
    var errorMessage: String?

    init(repository: PersonalValueRepository) {
        self.repository = repository
    }

    func loadPersonalValues() {
        do {
            errorMessage = nil
            personalValues = try repository.fetchAll()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func loadActivePersonalValues() {
        do {
            errorMessage = nil
            activePersonalValues = try repository.fetchAll()
                .filter { $0.archivedAt == nil }
                .sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func savePersonalValue(_ personalValue: PersonalValue) {
        do {
            errorMessage = nil
            try repository.save(personalValue)
            loadPersonalValues()
            loadActivePersonalValues()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func deletePersonalValue(_ personalValue: PersonalValue) {
        do {
            errorMessage = nil
            try repository.delete(personalValue)
            loadPersonalValues()
            loadActivePersonalValues()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
