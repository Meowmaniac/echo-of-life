//
//  SwiftDataPersonalValueRepository.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 21/10/2026.
//

import Foundation
import SwiftData

final class SwiftDataPersonalValueRepository: PersonalValueRepository {
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    func fetchAll() throws -> [PersonalValue] {
        let descriptor = FetchDescriptor<PersonalValue>(
            sortBy: [SortDescriptor(\.createdAt, order: .reverse)]
        )
        
        return try modelContext.fetch(descriptor)
    }
    
    func save(_ personalValue: PersonalValue) throws {
        modelContext.insert(personalValue)
        try modelContext.save()
    }
    
    func delete(_ personalValue: PersonalValue) throws {
        modelContext.delete(personalValue)
        try modelContext.save()
    }
}
