//
//  Hemisphere.swift
//  162CelestialLog
//

import Foundation

enum Hemisphere: String, CaseIterable, Codable {
    case northern = "Northern hemisphere"
    case southern = "Southern hemisphere"
    case equatorial = "Equatorial"

    var icon: String {
        switch self {
        case .northern: return "arrow.up"
        case .southern: return "arrow.down"
        case .equatorial: return "arrow.left.and.right"
        }
    }
}
