//
//  FilterChip.swift
//  162CelestialLog
//

import SwiftUI

struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let color: Color
    var action: () -> Void = {}

    var body: some View {
        Button(action: {
            withAnimation(.easeOut(duration: 0.18)) {
                action()
            }
        }) {
            Text(title)
                .font(.caption.weight(.semibold))
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(chipBackground)
                .overlay(
                    Capsule()
                        .strokeBorder(
                            LinearGradient(
                                colors: [
                                    color.opacity(isSelected ? 0.55 : 0.45),
                                    color.opacity(0.12),
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1
                        )
                )
                .foregroundColor(isSelected ? Color.celestialBackground : color)
                .shadow(color: Color.black.opacity(isSelected ? 0.22 : 0.12), radius: isSelected ? 5 : 3, y: isSelected ? 2 : 1)
        }
        .buttonStyle(.plain)
        .scaleEffect(isSelected ? 1.02 : 1)
    }

    private var chipBackground: some View {
        Group {
            if isSelected {
                Capsule()
                    .fill(
                        LinearGradient(
                            colors: [color, color.opacity(0.82)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            } else {
                Capsule()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.celestialCard,
                                Color.celestialBackground.opacity(0.38),
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
            }
        }
    }
}
