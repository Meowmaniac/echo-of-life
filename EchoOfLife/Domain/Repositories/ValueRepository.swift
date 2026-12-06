//
//  ValueRepository.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 28/09/2026.
//

import Foundation

protocol ValueRepository {
    func fetchAll() throws -> [Value]
    func save(_ value: Value) throws
    func delete(_ value: Value) throws
}
