//
//  Observation.swift
//  162CelestialLog
//

import Foundation

struct Observation: Identifiable, Codable, Hashable {
    let id: UUID
    var date: Date
    var starId: UUID?
    var starName: String
    var constellationId: UUID
    var constellationName: String
    var location: String?
    var equipment: String?
    var conditions: String?
    var notes: String?
    var rating: Int?
    var isFavorite: Bool
}
