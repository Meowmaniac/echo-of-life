//
//  LifeItemRepository.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 28/09/2026.
//

import Foundation

protocol LifeItemRepository {
    func fetchAll() throws -> [LifeItem]
    func save(_ lifeItem: LifeItem) throws
    func delete(_ lifeItem: LifeItem) throws
}
