//
//  StatCard.swift
//  162CelestialLog
//

import SwiftUI

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .center, spacing: 10) {
                ZStack {
                    Circle()
                        .fill(
                            RadialGradient(
                                colors: [color.opacity(0.35), color.opacity(0.08)],
                                center: .topLeading,
                                startRadius: 2,
                                endRadius: 28
                            )
                        )
                        .frame(width: 40, height: 40)
                    Image(systemName: icon)
                        .foregroundStyle(color, color.opacity(0.45))
                        .font(.title3.weight(.semibold))
                        .symbolRenderingMode(.palette)
                }
                Text(title)
                    .foregroundColor(.gray)
                    .font(.caption.weight(.medium))
                    .lineLimit(2)
                    .minimumScaleFactor(0.85)
            }

            Text(value)
                .foregroundColor(.white)
                .font(.title2.weight(.bold))
                .minimumScaleFactor(0.8)
                .lineLimit(1)
        }
        .padding(14)
        .frame(width: 148, alignment: .leading)
        .celestialCard(cornerRadius: 14, elevation: .medium)
        .overlay(alignment: .top) {
            RoundedRectangle(cornerRadius: 2, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [color, color.opacity(0.2)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .frame(height: 3)
                .padding(.horizontal, 10)
                .offset(y: -1)
        }
    }
}
