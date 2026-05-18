//
//  CelestialSectionHeader.swift
//  162CelestialLog
//

import SwiftUI

struct CelestialSectionHeader: View {
    let title: String
    var subtitle: String?
    var trailing: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .firstTextBaseline, spacing: 8) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(title.uppercased())
                        .font(.caption.weight(.bold))
                        .tracking(1.1)
                        .foregroundColor(.celestialStar)
                    if let subtitle {
                        Text(subtitle)
                            .font(.caption2)
                            .foregroundColor(.gray)
                    }
                }
                Spacer(minLength: 0)
                if let trailing {
                    Text(trailing)
                        .font(.caption.weight(.semibold))
                        .foregroundColor(.white.opacity(0.65))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(
                            Capsule()
                                .fill(Color.celestialStar.opacity(0.15))
                                .overlay(
                                    Capsule()
                                        .strokeBorder(Color.celestialStar.opacity(0.28), lineWidth: 1)
                                )
                        )
                }
            }

            Rectangle()
                .fill(
                    LinearGradient(
                        colors: [Color.celestialStar.opacity(0.45), Color.celestialStar.opacity(0.05)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .frame(height: 1)
        }
        .padding(.horizontal, 4)
    }
}
