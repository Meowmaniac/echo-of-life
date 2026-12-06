//
//  SwiftDataReflectionRepository.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 21/10/2026.
//

import Foundation
import SwiftData

final class SwiftDataReflectionRepository: ReflectionRepository {
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    func fetchAll() throws -> [Reflection] {
        let descriptor = FetchDescriptor<Reflection>(
            sortBy: [SortDescriptor(\.createdAt, order: .reverse)]
        )
        
        return try modelContext.fetch(descriptor)
    }
    
    func save(_ item: Reflection) throws {
        modelContext.insert(item)
        try modelContext.save()
    }
    
    func delete(_ item: Reflection) throws {
        modelContext.delete(item)
        try modelContext.save()
    }
}
