//
//  PersonalValueRepository.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 28/09/2026.
//

import Foundation

protocol PersonalValueRepository {
    func fetchAll() throws -> [PersonalValue]
    func save(_ personalValue: PersonalValue) throws
    func delete(_ personalValue: PersonalValue) throws
}
