//
//  ObservationCard.swift
//  162CelestialLog
//

import SwiftUI

/// Full-width observation cell for the observations list.
struct ObservationCard: View {
    let observation: Observation
    var showChevron: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(Color.celestialStar.opacity(0.14))
                        .frame(width: 52, height: 52)
                    Image(systemName: "binoculars.fill")
                        .font(.title2)
                        .foregroundStyle(Color.celestialStar, Color.celestialStar.opacity(0.45))
                        .symbolRenderingMode(.palette)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(observation.starName)
                        .foregroundColor(.white)
                        .font(.headline.weight(.bold))
                        .lineLimit(2)

                    Text(observation.constellationName)
                        .font(.subheadline.weight(.medium))
                        .foregroundColor(.celestialStar)

                    HStack(spacing: 6) {
                        Image(systemName: "clock.fill")
                            .font(.caption2)
                            .foregroundColor(.gray)
                        Text(formattedDate(observation.date))
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }

                Spacer(minLength: 0)

                VStack(alignment: .trailing, spacing: 8) {
                    if observation.isFavorite {
                        Image(systemName: "star.fill")
                            .font(.caption)
                            .foregroundColor(.celestialStar)
                    }
                    if let rating = observation.rating {
                        HStack(spacing: 2) {
                            ForEach(1...rating, id: \.self) { _ in
                                Image(systemName: "star.fill")
                                    .font(.caption2)
                                    .foregroundColor(.celestialStar)
                            }
                        }
                    }
                    if showChevron {
                        Image(systemName: "chevron.right")
                            .font(.caption.weight(.bold))
                            .foregroundColor(.white.opacity(0.25))
                    }
                }
            }

            if observation.location != nil || observation.equipment != nil || observation.conditions != nil {
                FlowMetaChips(observation: observation)
            }

            if let notes = observation.notes, !notes.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                Text(notes)
                    .font(.caption)
                    .foregroundColor(.gray.opacity(0.95))
                    .lineLimit(3)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(10)
                    .background(Color.celestialBackground.opacity(0.55))
                    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            }
        }
        .padding(14)
        .celestialCard(cornerRadius: 16, elevation: .subtle)
    }
}

// MARK: - Meta chips

private struct FlowMetaChips: View {
    let observation: Observation

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let location = observation.location {
                MetaChip(icon: "location.fill", text: location)
            }
            if let equipment = observation.equipment {
                MetaChip(icon: "scope", text: equipment)
            }
            if let conditions = observation.conditions {
                MetaChip(icon: "cloud.sun.fill", text: conditions)
            }
        }
    }
}

private struct MetaChip: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.caption.weight(.semibold))
                .foregroundColor(.celestialStar)
                .frame(width: 18)
            Text(text)
                .font(.caption)
                .foregroundColor(.white.opacity(0.82))
                .lineLimit(2)
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 8)
        .background(Color.celestialBackground.opacity(0.45))
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .strokeBorder(Color.celestialStar.opacity(0.12), lineWidth: 1)
        )
    }
}
