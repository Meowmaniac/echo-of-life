//
//  EchoOfLifeApp.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 28/09/2026.
//

import SwiftUI
import SwiftData

@main
struct EchoOfLifeApp: App {
    private let persistenceController: PersistenceController
    private let lifeItemRepository: LifeItemRepository
    private let valueRepository: ValueRepository
    private let reflectionRepository: ReflectionRepository

    init() {
        let persistenceController = PersistenceController()
        
        self.persistenceController = persistenceController
        self.lifeItemRepository = SwiftDataLifeItemRepository(
            modelContext: persistenceController.mainContext
        )
        self.valueRepository = SwiftDataValueRepository(
            modelContext: persistenceController.mainContext
        )
        self.reflectionRepository = SwiftDataReflectionRepository(
            modelContext: persistenceController.mainContext
        )
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView(
                lifeItemRepository: lifeItemRepository,
                reflectionRepository: reflectionRepository,
                valueRepository: valueRepository
            )
        }
        .modelContainer(persistenceController.container)
    }
}
