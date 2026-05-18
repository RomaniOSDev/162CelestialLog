//
//  Star.swift
//  162CelestialLog
//

import Foundation

struct Star: Identifiable, Codable, Hashable {
    let id: UUID
    var name: String
    var designation: String
    var brightness: StarBrightness
    var constellationId: UUID
    var constellationName: String
    var rightAscension: String?
    var declination: String?
    var distance: Double?
    var temperature: Int?
    var color: String?
    var description: String?
    var isFavorite: Bool
}
