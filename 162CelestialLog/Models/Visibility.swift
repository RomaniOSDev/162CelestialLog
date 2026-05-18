//
//  Visibility.swift
//  162CelestialLog
//

import Foundation

enum Visibility: String, CaseIterable, Codable {
    case allYear = "All year"
    case summer = "Summer"
    case winter = "Winter"
    case spring = "Spring"
    case autumn = "Autumn"
    case nightOnly = "Night only"

    var icon: String {
        switch self {
        case .allYear: return "calendar"
        case .summer: return "sun.max.fill"
        case .winter: return "snowflake"
        case .spring: return "leaf.fill"
        case .autumn: return "wind"
        case .nightOnly: return "moon.stars"
        }
    }
}
