//
//  ObservationRow.swift
//  162CelestialLog
//

import SwiftUI

/// Compact observation cell (e.g. dashboard).
struct ObservationRow: View {
    let observation: Observation
    var showChevron: Bool = false

    var body: some View {
        HStack(spacing: 0) {
            RoundedRectangle(cornerRadius: 3, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [Color.celestialStar, Color.celestialStar.opacity(0.35)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: 4)
                .padding(.vertical, 6)
                .padding(.trailing, 12)

            ZStack {
                Circle()
                    .fill(Color.celestialStar.opacity(0.14))
                    .frame(width: 44, height: 44)
                Image(systemName: "binoculars.fill")
                    .foregroundStyle(Color.celestialStar, Color.celestialStar.opacity(0.4))
                    .font(.title3)
                    .symbolRenderingMode(.palette)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(observation.starName)
                    .foregroundColor(.white)
                    .font(.headline.weight(.semibold))
                    .lineLimit(1)

                HStack(spacing: 6) {
                    Image(systemName: "sparkles")
                        .font(.caption2)
                        .foregroundColor(.celestialStar.opacity(0.85))
                    Text(observation.constellationName)
                        .font(.caption)
                        .foregroundColor(.gray)
                        .lineLimit(1)
                }
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                Text(formattedShortDate(observation.date))
                    .font(.caption.weight(.medium))
                    .foregroundColor(.white.opacity(0.75))
                Text(formattedTime(observation.date))
                    .font(.caption2)
                    .foregroundColor(.gray)

                if let rating = observation.rating {
                    HStack(spacing: 2) {
                        ForEach(1...rating, id: \.self) { _ in
                            Image(systemName: "star.fill")
                                .font(.caption2)
                                .foregroundColor(.celestialStar)
                        }
                    }
                }
            }

            if showChevron {
                Image(systemName: "chevron.right")
                    .font(.caption.weight(.bold))
                    .foregroundColor(.white.opacity(0.25))
                    .padding(.leading, 6)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .celestialCard(cornerRadius: 14, elevation: .subtle)
    }
}
