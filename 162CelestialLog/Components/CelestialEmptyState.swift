//
//  CelestialEmptyState.swift
//  162CelestialLog
//

import SwiftUI

struct CelestialEmptyState: View {
    let systemImage: String
    let title: String
    var message: String?

    var body: some View {
        VStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(Color.celestialStar.opacity(0.12))
                    .frame(width: 88, height: 88)
                Image(systemName: systemImage)
                    .font(.system(size: 36, weight: .medium))
                    .foregroundStyle(Color.celestialStar, Color.celestialStar.opacity(0.4))
                    .symbolRenderingMode(.palette)
            }
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
            if let message {
                Text(message)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(28)
        .celestialCard(cornerRadius: 16, elevation: .subtle)
    }
}
