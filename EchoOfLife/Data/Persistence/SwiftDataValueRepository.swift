//
//  SwiftDataValueRepository.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 21/10/2026.
//

import Foundation
import SwiftData

final class SwiftDataValueRepository: ValueRepository {
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    func fetchAll() throws -> [Value] {
        let descriptor = FetchDescriptor<Value>(
            sortBy: [SortDescriptor(\.createdAt, order: .reverse)]
        )
        
        return try modelContext.fetch(descriptor)
    }
    
    func save(_ item: Value) throws {
        modelContext.insert(item)
        try modelContext.save()
    }
    
    func delete(_ item: Value) throws {
        modelContext.delete(item)
        try modelContext.save()
    }
}
