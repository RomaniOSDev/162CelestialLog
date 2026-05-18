//
//  StarRow.swift
//  162CelestialLog
//

import SwiftUI

struct StarRow: View {
    let star: Star

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(Color.celestialStar.opacity(0.12))
                    .frame(width: 44, height: 44)
                Image(systemName: star.brightness.icon)
                    .foregroundStyle(star.brightness.starTint, star.brightness.starTint.opacity(0.4))
                    .font(.title3.weight(.semibold))
                    .symbolRenderingMode(.palette)
            }

            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 6) {
                    Text(star.name)
                        .foregroundColor(.white)
                        .font(.headline.weight(.semibold))
                    if star.isFavorite {
                        Image(systemName: "star.fill")
                            .font(.caption2)
                            .foregroundColor(.celestialStar)
                    }
                }

                if !star.designation.isEmpty {
                    Text(star.designation)
                        .font(.caption)
                        .foregroundColor(.celestialStar.opacity(0.95))
                        .lineLimit(1)
                }

                HStack(spacing: 8) {
                    Text(star.brightness.description)
                        .font(.caption2)
                        .foregroundColor(.gray)
                    if let distance = star.distance {
                        Text("· \(Int(distance)) ly")
                            .font(.caption2.weight(.semibold))
                            .foregroundColor(.celestialStar.opacity(0.85))
                    }
                }
            }

            Spacer(minLength: 0)

            Image(systemName: "chevron.right")
                .font(.caption.weight(.bold))
                .foregroundColor(.white.opacity(0.22))
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .celestialCard(cornerRadius: 12, elevation: .subtle)
        .padding(.horizontal)
    }
}
