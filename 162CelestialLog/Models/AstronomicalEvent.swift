//
//  AstronomicalEvent.swift
//  162CelestialLog
//

import Foundation

struct AstronomicalEvent: Identifiable, Codable, Hashable {
    let id: UUID
    var name: String
    var date: Date
    var description: String
    var visibility: String?
    var isNotified: Bool
}
