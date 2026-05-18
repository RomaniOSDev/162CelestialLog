//
//  ConstellationDetailCard.swift
//  162CelestialLog
//

import SwiftUI

struct ConstellationDetailCard: View {
    let constellation: Constellation

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(constellation.name)
                        .font(.headline.weight(.bold))
                        .foregroundColor(.white)
                        .lineLimit(2)
                        .minimumScaleFactor(0.9)

                    Text(constellation.latinName)
                        .font(.caption.italic())
                        .foregroundColor(.celestialStar)
                        .lineLimit(2)
                }
                Spacer(minLength: 8)
                VStack(alignment: .trailing, spacing: 6) {
                    Text(constellation.abbreviation)
                        .font(.caption.monospaced().weight(.heavy))
                        .foregroundColor(.celestialBackground)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.celestialStar)
                        .clipShape(RoundedRectangle(cornerRadius: 6, style: .continuous))
                    if constellation.isFavorite {
                        Image(systemName: "star.fill")
                            .foregroundColor(.celestialStar)
                            .font(.caption.weight(.bold))
                    }
                }
            }

            Text(constellation.description)
                .font(.caption)
                .foregroundColor(.gray)
                .lineLimit(3)
                .fixedSize(horizontal: false, vertical: true)

            HStack(spacing: 10) {
                Label(constellation.hemisphere.rawValue, systemImage: constellation.hemisphere.icon)
                    .font(.caption2.weight(.medium))
                    .foregroundColor(.white.opacity(0.7))
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)
                Spacer(minLength: 0)
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .font(.caption2)
                    Text("\(constellation.stars.count)")
                        .font(.caption2.weight(.bold))
                }
                .foregroundColor(.celestialStar)
            }
        }
        .padding(12)
        .celestialCard(cornerRadius: 14, elevation: .subtle)
    }
}
