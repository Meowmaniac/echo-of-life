//
//  ReflectionRepository.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 28/09/2026.
//

import Foundation

protocol ReflectionRepository {
    func fetchAll() throws -> [Reflection]
    func save(_ reflection: Reflection) throws
    func delete(_ reflection: Reflection) throws
}
