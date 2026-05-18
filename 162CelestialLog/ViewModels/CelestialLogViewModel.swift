//
//  CelestialLogViewModel.swift
//  162CelestialLog
//

import Combine
import Foundation
import UserNotifications

@MainActor
final class CelestialLogViewModel: ObservableObject {
    @Published var constellations: [Constellation] = []
    @Published var observations: [Observation] = []
    @Published var events: [AstronomicalEvent] = []

    @Published var constellationSearchText: String = ""
    @Published var starSearchText: String = ""
    @Published var selectedHemisphere: Hemisphere?
    @Published var selectedBrightness: StarBrightness?

    var totalStars: Int {
        constellations.reduce(0) { $0 + $1.stars.count }
    }

    var visibleNowCount: String {
        let currentSeason = currentSeasonToken
        let visible = constellations.filter {
            $0.visibility.rawValue == currentSeason || $0.visibility == .allYear
        }
        return "\(visible.count)"
    }

    var seasonalConstellations: [Constellation] {
        let currentSeason = currentSeasonToken
        return constellations
            .filter { $0.visibility.rawValue == currentSeason || $0.visibility == .allYear }
            .prefix(5)
            .map { $0 }
    }

    var recentObservations: [Observation] {
        Array(observations.sorted { $0.date > $1.date }.prefix(10))
    }

    var nextUpcomingEvent: AstronomicalEvent? {
        let startOfToday = Calendar.current.startOfDay(for: Date())
        return events
            .filter { $0.date >= startOfToday }
            .sorted { $0.date < $1.date }
            .first
    }

    var upcomingEventsWithinTwoWeeks: Int {
        guard let end = Calendar.current.date(byAdding: .day, value: 14, to: Date()) else { return 0 }
        let now = Date()
        return events.filter { $0.date >= now && $0.date <= end }.count
    }

    /// Decorative “moon & sky” hint for the home widget (English).
    var homeMoonPhase: (symbol: String, label: String) {
        let day = Calendar.current.component(.day, from: Date())
        let month = Calendar.current.component(.month, from: Date())
        let idx = (day + month) % 6
        let phases: [(String, String)] = [
            ("moon.fill", "Night window"),
            ("moon.stars", "Stargazing"),
            ("moon.haze.fill", "Haze check"),
            ("cloud.moon.fill", "Partly cloudy"),
            ("sparkles", "Meteor watch"),
            ("sun.horizon.fill", "Twilight plan"),
        ]
        return phases[idx]
    }

    var filteredConstellations: [Constellation] {
        var result = constellations

        if let hemisphere = selectedHemisphere {
            result = result.filter { $0.hemisphere == hemisphere }
        }

        if !constellationSearchText.isEmpty {
            result = result.filter {
                $0.name.localizedCaseInsensitiveContains(constellationSearchText)
                    || $0.latinName.localizedCaseInsensitiveContains(constellationSearchText)
            }
        }

        return result.sorted { $0.name < $1.name }
    }

    var filteredStars: [Star] {
        var result = constellations.flatMap { $0.stars }

        if let brightness = selectedBrightness {
            result = result.filter { $0.brightness == brightness }
        }

        if !starSearchText.isEmpty {
            result = result.filter {
                $0.name.localizedCaseInsensitiveContains(starSearchText)
                    || $0.designation.localizedCaseInsensitiveContains(starSearchText)
            }
        }

        return result.sorted { $0.brightness.rawValue < $1.brightness.rawValue }
    }

    struct HemisphereStat: Identifiable {
        let id: String
        let name: String
        let icon: String
        let count: Int
    }

    var hemisphereStats: [HemisphereStat] {
        let grouped = Dictionary(grouping: constellations, by: \.hemisphere)
        return grouped.map { hemisphere, cons in
            HemisphereStat(
                id: hemisphere.rawValue,
                name: hemisphere.rawValue,
                icon: hemisphere.icon,
                count: cons.count
            )
        }
        .sorted { $0.count > $1.count }
    }

    struct ObservedConstellation: Identifiable {
        let id: String
        let name: String
        let count: Int
    }

    var topObservedConstellations: [ObservedConstellation] {
        let grouped = Dictionary(grouping: observations, by: \.constellationName)
        return grouped.map { name, obs in
            ObservedConstellation(id: name, name: name, count: obs.count)
        }
        .sorted { $0.count > $1.count }
        .prefix(5)
        .map { $0 }
    }

    private var currentSeasonToken: String {
        let month = Calendar.current.component(.month, from: Date())
        switch month {
        case 12, 1, 2: return Visibility.winter.rawValue
        case 3, 4, 5: return Visibility.spring.rawValue
        case 6, 7, 8: return Visibility.summer.rawValue
        default: return Visibility.autumn.rawValue
        }
    }

    func addConstellation(_ constellation: Constellation) {
        constellations.append(constellation)
        saveToUserDefaults()
    }

    func updateConstellation(_ constellation: Constellation) {
        guard let index = constellations.firstIndex(where: { $0.id == constellation.id }) else { return }
        constellations[index] = constellation
        saveToUserDefaults()
    }

    func deleteConstellation(_ constellation: Constellation) {
        constellations.removeAll { $0.id == constellation.id }
        observations.removeAll { $0.constellationId == constellation.id }
        saveToUserDefaults()
    }

    func toggleFavoriteConstellation(_ constellation: Constellation) {
        guard let index = constellations.firstIndex(where: { $0.id == constellation.id }) else { return }
        constellations[index].isFavorite.toggle()
        saveToUserDefaults()
    }

    func addStar(_ star: Star, to constellationId: UUID) {
        guard let index = constellations.firstIndex(where: { $0.id == constellationId }) else { return }
        constellations[index].stars.append(star)
        saveToUserDefaults()
    }

    func updateStar(_ star: Star) {
        for i in constellations.indices {
            if let j = constellations[i].stars.firstIndex(where: { $0.id == star.id }) {
                constellations[i].stars[j] = star
                break
            }
        }
        saveToUserDefaults()
    }

    func deleteStar(_ star: Star) {
        for i in constellations.indices {
            constellations[i].stars.removeAll { $0.id == star.id }
        }
        observations.removeAll { $0.starId == star.id }
        saveToUserDefaults()
    }

    func toggleFavoriteStar(_ star: Star) {
        for i in constellations.indices {
            if let j = constellations[i].stars.firstIndex(where: { $0.id == star.id }) {
                constellations[i].stars[j].isFavorite.toggle()
                break
            }
        }
        saveToUserDefaults()
    }

    func addObservation(_ observation: Observation) {
        observations.append(observation)
        saveToUserDefaults()
    }

    func updateObservation(_ observation: Observation) {
        guard let index = observations.firstIndex(where: { $0.id == observation.id }) else { return }
        observations[index] = observation
        saveToUserDefaults()
    }

    func deleteObservation(_ observation: Observation) {
        observations.removeAll { $0.id == observation.id }
        saveToUserDefaults()
    }

    func addEvent(_ event: AstronomicalEvent) {
        events.append(event)
        if event.isNotified {
            scheduleEventNotification(for: event)
        }
        saveToUserDefaults()
    }

    func updateEvent(_ event: AstronomicalEvent) {
        guard let index = events.firstIndex(where: { $0.id == event.id }) else { return }
        cancelEventNotification(for: events[index])
        events[index] = event
        if events[index].isNotified {
            scheduleEventNotification(for: events[index])
        }
        saveToUserDefaults()
    }

    func deleteEvent(_ event: AstronomicalEvent) {
        events.removeAll { $0.id == event.id }
        cancelEventNotification(for: event)
        saveToUserDefaults()
    }

    func toggleNotification(_ event: AstronomicalEvent) {
        guard let index = events.firstIndex(where: { $0.id == event.id }) else { return }
        events[index].isNotified.toggle()
        if events[index].isNotified {
            scheduleEventNotification(for: events[index])
        } else {
            cancelEventNotification(for: events[index])
        }
        saveToUserDefaults()
    }

    private func scheduleEventNotification(for event: AstronomicalEvent) {
        let content = UNMutableNotificationContent()
        content.title = "Upcoming event"
        content.body = event.name
        content.sound = .default

        let triggerDate = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute], from: event.date)
        let trigger = UNCalendarNotificationTrigger(dateMatching: triggerDate, repeats: false)

        let request = UNNotificationRequest(identifier: event.id.uuidString, content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request)
    }

    private func cancelEventNotification(for event: AstronomicalEvent) {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [event.id.uuidString])
    }

    private let constellationsKey = "celestiallog_constellations"
    private let observationsKey = "celestiallog_observations"
    private let eventsKey = "celestiallog_events"

    func saveToUserDefaults() {
        if let encoded = try? JSONEncoder().encode(constellations) {
            UserDefaults.standard.set(encoded, forKey: constellationsKey)
        }
        if let encoded = try? JSONEncoder().encode(observations) {
            UserDefaults.standard.set(encoded, forKey: observationsKey)
        }
        if let encoded = try? JSONEncoder().encode(events) {
            UserDefaults.standard.set(encoded, forKey: eventsKey)
        }
    }

    func loadFromUserDefaults() {
        if let data = UserDefaults.standard.data(forKey: constellationsKey),
           let decoded = try? JSONDecoder().decode([Constellation].self, from: data) {
            constellations = decoded
        }

        if let data = UserDefaults.standard.data(forKey: observationsKey),
           let decoded = try? JSONDecoder().decode([Observation].self, from: data) {
            observations = decoded
        }

        if let data = UserDefaults.standard.data(forKey: eventsKey),
           let decoded = try? JSONDecoder().decode([AstronomicalEvent].self, from: data) {
            events = decoded
        }

        if constellations.isEmpty {
            loadDemoData()
        }
    }

    private func loadDemoData() {
        let constellationId = UUID()
        let star1 = Star(
            id: UUID(),
            name: "Alioth",
            designation: "Epsilon Ursae Majoris",
            brightness: .magnitude2,
            constellationId: constellationId,
            constellationName: "Ursa Major",
            rightAscension: "12h 54m",
            declination: "+55° 58′",
            distance: 82.6,
            temperature: 9400,
            color: "White",
            description: "Bright star in the Big Dipper handle.",
            isFavorite: true
        )

        let constellation = Constellation(
            id: constellationId,
            name: "Ursa Major",
            latinName: "Ursa Major",
            abbreviation: "UMa",
            hemisphere: .northern,
            visibility: .allYear,
            description: "One of the best-known constellations of the northern sky.",
            mythology: "In Greek myth, Callisto was turned into a bear and placed among the stars.",
            brightestStar: "Alioth",
            area: 1280,
            stars: [star1],
            isFavorite: true,
            createdAt: Date()
        )

        constellations = [constellation]

        let observation = Observation(
            id: UUID(),
            date: Date().addingTimeInterval(-86400 * 2),
            starId: star1.id,
            starName: star1.name,
            constellationId: constellation.id,
            constellationName: constellation.name,
            location: "Country house",
            equipment: "10×50 binoculars",
            conditions: "Clear, cloudless",
            notes: "Dipper asterism very clear.",
            rating: 5,
            isFavorite: true
        )

        observations = [observation]

        let event = AstronomicalEvent(
            id: UUID(),
            name: "Perseids meteor shower peak",
            date: Date().addingTimeInterval(86400 * 14),
            description: "Peak activity up to about 100 meteors per hour under dark skies.",
            visibility: "Northern hemisphere",
            isNotified: true
        )

        events = [event]
        saveToUserDefaults()
    }
}
