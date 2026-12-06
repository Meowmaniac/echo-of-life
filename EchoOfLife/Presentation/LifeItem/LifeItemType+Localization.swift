//
//  LifeItemType+Localization.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 06/12/2026.
//

import SwiftUI

extension LifeItemType {
    var localizedTitle: LocalizedStringKey {
        switch self {
        case .desire:
            "Desire"
        case .dream:
            "Dream"
        case .experience:
            "Experience"
        case .challenge:
            "Challenge"
        }
    }
}
