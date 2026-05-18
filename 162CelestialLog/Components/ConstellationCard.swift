//
//  ConstellationCard.swift
//  162CelestialLog
//

import SwiftUI

struct ConstellationCard: View {
    let constellation: Constellation

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: "sparkles")
                    .font(.caption.weight(.bold))
                    .foregroundColor(.celestialStar.opacity(0.85))
                Spacer()
                Image(systemName: constellation.visibility.icon)
                    .font(.caption)
                    .foregroundColor(.celestialStar.opacity(0.75))
            }

            Text(constellation.name)
                .font(.headline.weight(.bold))
                .foregroundColor(.white)
                .lineLimit(2)
                .minimumScaleFactor(0.85)

            Text(constellation.latinName)
                .font(.caption.italic())
                .foregroundColor(.celestialStar)
                .lineLimit(2)

            Text(constellation.visibility.rawValue)
                .font(.caption2.weight(.semibold))
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(constellation.visibility == .allYear ? Color.celestialStar.opacity(0.22) : Color.celestialBackground.opacity(0.5))
                .foregroundColor(constellation.visibility == .allYear ? Color.celestialStar : .gray)
                .clipShape(Capsule())

            HStack(spacing: 6) {
                Image(systemName: "star.fill")
                    .font(.caption2)
                    .foregroundColor(.celestialStar)
                Text("\(constellation.stars.count) stars")
                    .font(.caption2.weight(.medium))
                    .foregroundColor(.gray)
            }
        }
        .padding(14)
        .frame(width: 172, alignment: .leading)
        .celestialCard(cornerRadius: 16, elevation: .subtle)
    }
}
