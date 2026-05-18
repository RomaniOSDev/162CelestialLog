//
//  StarBrightness.swift
//  162CelestialLog
//

import SwiftUI

enum StarBrightness: Int, CaseIterable, Codable {
    case magnitude1 = 1
    case magnitude2 = 2
    case magnitude3 = 3
    case magnitude4 = 4
    case magnitude5 = 5

    var description: String {
        switch self {
        case .magnitude1: return "1m (very bright)"
        case .magnitude2: return "2m (bright)"
        case .magnitude3: return "3m (medium)"
        case .magnitude4: return "4m (faint)"
        case .magnitude5: return "5m (very faint)"
        }
    }

    var icon: String {
        switch self {
        case .magnitude1, .magnitude2: return "star.fill"
        case .magnitude3: return "star.leadinghalf.filled"
        case .magnitude4, .magnitude5: return "star"
        }
    }

    var starTint: Color {
        switch self {
        case .magnitude1, .magnitude2:
            return .celestialStar
        case .magnitude3:
            return .celestialStar.opacity(0.8)
        case .magnitude4, .magnitude5:
            return .celestialStar.opacity(0.5)
        }
    }
}
