//
//  ObservationSession.swift
//  162CelestialLog
//

import Foundation

struct ObservationSession: Identifiable, Codable, Hashable {
    let id: UUID
    let date: Date
    var location: String
    var conditions: String
    var equipment: [String]
    var observations: [Observation]
    var notes: String?
}
