//
//  PreviewData.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 29/09/2026.
//

import Foundation
import SwiftData

/// Sample data and wired-up dependencies for SwiftUI previews.
/// Everything lives in an in-memory container, so previews never touch real data.
@MainActor
enum PreviewData {
    // MARK: - Container

    static var container: ModelContainer { sampleDatabase.container }

    // MARK: - Repositories

    static let lifeItemRepository: LifeItemRepository = SwiftDataLifeItemRepository(
        modelContext: container.mainContext
    )
    static let valueRepository: ValueRepository = SwiftDataValueRepository(
        modelContext: container.mainContext
    )
    static let reflectionRepository: ReflectionRepository = SwiftDataReflectionRepository(
        modelContext: container.mainContext
    )

    // MARK: - ViewModels

    static let lifeItemViewModel = LifeItemViewModel(repository: lifeItemRepository)
    static let valueViewModel = ValueViewModel(repository: valueRepository)
    static let reflectionViewModel = ReflectionViewModel(repository: reflectionRepository)

    // MARK: - Sample models
    // Views that show one object (detail and edit screens) take it as a parameter,
    // so their previews need a single sample. List views load everything through the ViewModels.

    /// A dream with values and linked reflections.
    /// For `LifeItemDetailView` and `LifeItemEditView`.
    static var lifeItem: LifeItem { sampleDatabase.lifeItem }
    /// An active value linked to life items.
    /// For `ValueDetailView` and `ValueEditView`.
    static var value: Value { sampleDatabase.value }
    /// A reflection linked to `lifeItem`.
    /// For `ReflectionDetailView` and `ReflectionEditView`.
    static var reflection: Reflection { sampleDatabase.reflection }
    /// All sample values, including an archived one.
    /// For `ValueSelectView`, which takes its values as a parameter.
    static var values: [Value] { sampleDatabase.values }

    // MARK: - Setup

    /// Built once, on first access, so the container and the sample models always belong together.
    private static let sampleDatabase = SampleDatabase()

    /// An in-memory container filled with sample data.
    private struct SampleDatabase {
        let container: ModelContainer

        // The same instances that are inserted into `container`, set at the end of `init`,
        // so previews show their relationships and edits go through the real context.
        let lifeItem: LifeItem
        let value: Value
        let reflection: Reflection
        let values: [Value]

        init() {
            do {
                container = try ModelContainer(
                    for: LifeItem.self, Value.self, Reflection.self,
                    configurations: ModelConfiguration(isStoredInMemoryOnly: true)
                )
                let context = container.mainContext

                // Values
                let curiosity = Value(name: "Curiosity", details: "Keep learning and exploring new things.")
                let health = Value(name: "Health", details: "Move every day, sleep well.")
                let freedom = Value(name: "Freedom")
                let family = Value(name: "Family")
                let career = Value(name: "Career growth", archivedAt: Self.date(2026, 10, 1))
                let values = [curiosity, health, freedom, family, career]
                values.forEach { context.insert($0) }

                // Life items: insert first, then link relationships.
                let japan = LifeItem(
                    type: .dream,
                    title: "Travel to Japan",
                    details: "Visit Akihabara and Kyoto during cherry blossom season. Learn basic phrases: sumimasen, arigatou gozaimasu, doko desu ka.",
                    createdAt: Self.date(2026, 9, 29)
                )
                let japanese = LifeItem(
                    type: .experience,
                    title: "Started learning Japanese",
                    createdAt: Self.date(2026, 10, 3),
                    occurredAt: Self.date(2026, 10, 3),
                    isAchievement: true
                )
                let halfMarathon = LifeItem(
                    type: .challenge,
                    title: "Run a half marathon",
                    details: "Train three times a week.",
                    createdAt: Self.date(2026, 10, 12)
                )
                let surfing = LifeItem(
                    type: .desire,
                    title: "Learn to surf",
                    createdAt: Self.date(2026, 11, 2)
                )
                [japan, japanese, halfMarathon, surfing].forEach { context.insert($0) }

                japan.values = [curiosity, freedom]
                japanese.values = [curiosity]
                japanese.parentItem = japan
                halfMarathon.values = [health]
                surfing.values = [health, freedom]

                // Reflections
                let japanReflection = Reflection(
                    text: "Watched a documentary about Kyoto. Even more sure I want to go in spring.",
                    createdAt: Self.date(2026, 10, 5)
                )
                let lessonReflection = Reflection(
                    text: "First Japanese lesson was harder than expected, but fun.",
                    createdAt: Self.date(2026, 10, 3)
                )
                let monthReflection = Reflection(
                    text: "October was about building small habits.",
                    createdAt: Self.date(2026, 11, 1),
                    period: .month,
                    periodStart: Self.date(2026, 10, 1)
                )
                let dayReflection = Reflection(
                    text: "Quiet day, long walk in the park.",
                    createdAt: Self.date(2026, 11, 20)
                )
                [japanReflection, lessonReflection, monthReflection, dayReflection].forEach { context.insert($0) }

                japanReflection.lifeItem = japan
                lessonReflection.lifeItem = japanese

                try context.save()

                lifeItem = japan
                value = curiosity
                reflection = japanReflection
                self.values = values
            } catch {
                fatalError("Failed to create preview container: \(error)")
            }
        }

        private static func date(_ year: Int, _ month: Int, _ day: Int) -> Date {
            Calendar.current.date(from: DateComponents(year: year, month: month, day: day, hour: 12)) ?? .now
        }
    }
}
