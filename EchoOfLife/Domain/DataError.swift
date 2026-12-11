//
//  DataError.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 11/12/2026.
//

import Foundation

enum DataError: LocalizedError {
    case loadFailed
    case saveFailed
    case deleteFailed

    var errorDescription: String? {
        switch self {
        case .loadFailed: "Couldn't load your data"
        case .saveFailed: "Couldn't save your changes"
        case .deleteFailed: "Couldn't delete this item"
        }
    }
}
