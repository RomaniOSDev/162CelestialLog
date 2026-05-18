//
//  StarDetailRow.swift
//  162CelestialLog
//

import SwiftUI

struct StarDetailRow: View {
    let star: Star
    var onFavoriteToggle: (() -> Void)?

    var body: some View {
        HStack(spacing: 14) {
            MagnitudeRing(brightness: star.brightness)

            VStack(alignment: .leading, spacing: 5) {
                HStack(spacing: 8) {
                    Text(star.name)
                        .foregroundColor(.white)
                        .font(.headline.weight(.semibold))
                        .lineLimit(1)

                    if star.isFavorite {
                        Image(systemName: "star.fill")
                            .foregroundColor(.celestialStar)
                            .font(.caption)
                    }
                }

                Text(star.constellationName)
                    .font(.caption.weight(.medium))
                    .foregroundColor(.celestialStar.opacity(0.95))

                Text(star.brightness.description)
                    .font(.caption2)
                    .foregroundColor(.gray)

                if let distance = star.distance {
                    Text("\(Int(distance)) ly")
                        .font(.caption2.weight(.semibold))
                        .foregroundColor(.celestialStar.opacity(0.9))
                }
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 8) {
                if let color = star.color {
                    Text(color)
                        .font(.caption2.weight(.semibold))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Color.celestialBackground.opacity(0.55))
                        .foregroundColor(.celestialStar)
                        .clipShape(Capsule())
                        .overlay(
                            Capsule()
                                .strokeBorder(Color.celestialStar.opacity(0.25), lineWidth: 1)
                        )
                }

                if let onFavoriteToggle {
                    Button(action: onFavoriteToggle) {
                        Image(systemName: star.isFavorite ? "star.fill" : "star")
                            .font(.body.weight(.semibold))
                            .foregroundStyle(star.isFavorite ? Color.celestialStar : Color.white.opacity(0.45))
                            .frame(width: 40, height: 40)
                            .background(Color.celestialBackground.opacity(0.5))
                            .clipShape(Circle())
                            .overlay(
                                Circle()
                                    .strokeBorder(Color.celestialStar.opacity(0.2), lineWidth: 1)
                            )
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(star.isFavorite ? "Remove from favorites" : "Add to favorites")
                }
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .celestialCard(cornerRadius: 14, elevation: .subtle)
    }
}

// MARK: - Magnitude ring

private struct MagnitudeRing: View {
    let brightness: StarBrightness

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.white.opacity(0.08), lineWidth: 4)
                .frame(width: 48, height: 48)
            Circle()
                .trim(from: 0, to: CGFloat(6 - brightness.rawValue) / 5.0)
                .stroke(
                    AngularGradient(
                        colors: [brightness.starTint, brightness.starTint.opacity(0.35)],
                        center: .center
                    ),
                    style: StrokeStyle(lineWidth: 4, lineCap: .round)
                )
                .frame(width: 48, height: 48)
                .rotationEffect(.degrees(-90))
            Image(systemName: brightness.icon)
                .font(.body.weight(.semibold))
                .foregroundStyle(brightness.starTint, brightness.starTint.opacity(0.45))
                .symbolRenderingMode(.palette)
        }
    }
}
