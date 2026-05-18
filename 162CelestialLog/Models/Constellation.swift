//
//  Constellation.swift
//  162CelestialLog
//

import Foundation

struct Constellation: Identifiable, Codable, Hashable {
    let id: UUID
    var name: String
    var latinName: String
    var abbreviation: String
    var hemisphere: Hemisphere
    var visibility: Visibility
    var description: String
    var mythology: String?
    var brightestStar: String?
    var area: Int?
    var stars: [Star]
    var isFavorite: Bool
    let createdAt: Date
}
