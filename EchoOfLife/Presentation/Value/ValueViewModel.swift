//
//  ValueViewModel.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 21/10/2026.
//

import Foundation

@Observable
final class ValueViewModel {
    private let repository: ValueRepository

    private(set) var values: [Value] = []
    /// Non-archived values sorted by name, for pickers.
    private(set) var activeValues: [Value] = []
    var errorMessage: String?

    init(repository: ValueRepository) {
        self.repository = repository
    }

    func loadValues() {
        do {
            errorMessage = nil
            values = try repository.fetchAll()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func loadActiveValues() {
        do {
            errorMessage = nil
            activeValues = try repository.fetchAll()
                .filter { $0.archivedAt == nil }
                .sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func saveValue(_ value: Value) {
        do {
            errorMessage = nil
            try repository.save(value)
            loadValues()
            loadActiveValues()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func deleteValue(_ value: Value) {
        do {
            errorMessage = nil
            try repository.delete(value)
            loadValues()
            loadActiveValues()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
