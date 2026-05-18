//
//  EventCard.swift
//  162CelestialLog
//

import SwiftUI

struct EventCard: View {
    let event: AstronomicalEvent

    private var proximity: String {
        eventProximityLabel(for: event.date)
    }

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            VStack(spacing: 4) {
                Text(dayOfMonth(event.date))
                    .font(.title2.weight(.heavy))
                    .foregroundColor(.white)
                Text(monthAbbrev(event.date).uppercased())
                    .font(.caption2.weight(.bold))
                    .foregroundColor(.celestialStar)
            }
            .frame(width: 54)
            .padding(.vertical, 10)
            .background(Color.celestialBackground.opacity(0.55))
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .strokeBorder(Color.celestialStar.opacity(0.28), lineWidth: 1)
            )

            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .firstTextBaseline) {
                    Text(event.name)
                        .font(.headline.weight(.bold))
                        .foregroundColor(.white)
                        .lineLimit(2)
                    Spacer(minLength: 8)
                    if event.isNotified {
                        Image(systemName: "bell.badge.fill")
                            .font(.body)
                            .foregroundStyle(Color.celestialStar, Color.white.opacity(0.35))
                            .symbolRenderingMode(.palette)
                    }
                }

                Text(proximity)
                    .font(.caption.weight(.bold))
                    .foregroundColor(daysFromToday(to: event.date) >= 0 ? Color.celestialStar : .gray)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.celestialStar.opacity(daysFromToday(to: event.date) >= 0 ? 0.12 : 0.05))
                    .clipShape(Capsule())

                Text(event.description)
                    .font(.caption)
                    .foregroundColor(.gray)
                    .lineLimit(3)

                if let visibility = event.visibility, !visibility.isEmpty {
                    Label(visibility, systemImage: "globe")
                        .font(.caption2)
                        .foregroundColor(.white.opacity(0.55))
                        .lineLimit(1)
                }
            }

            Spacer(minLength: 0)
        }
        .padding(14)
        .celestialCard(cornerRadius: 16, elevation: .subtle)
    }

    private func dayOfMonth(_ date: Date) -> String {
        let d = Calendar.current.component(.day, from: date)
        return String(d)
    }

    private func monthAbbrev(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "MMM"
        return formatter.string(from: date)
    }
}
