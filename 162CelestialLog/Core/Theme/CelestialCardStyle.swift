//
//  CelestialCardStyle.swift
//  162CelestialLog
//

import SwiftUI

// MARK: - Elevation (single shadow pass — keep scroll smooth)

enum CelestialElevation: Equatable {
    /// Lists / dense grids: minimal shadow.
    case subtle
    /// Default cards.
    case medium
    /// Hero / FAB-style emphasis (use sparingly).
    case strong

    fileprivate var shadow: (radius: CGFloat, y: CGFloat, opacity: Double) {
        switch self {
        case .subtle: return (4, 2, 0.2)
        case .medium: return (7, 4, 0.28)
        case .strong: return (11, 6, 0.34)
        }
    }
}

/// Card surface: soft vertical gradient, top light rim, cyan edge, one shadow.
struct CelestialCardModifier: ViewModifier {
    var cornerRadius: CGFloat = 14
    var glowOpacity: Double = 0.28
    var elevation: CelestialElevation = .medium

    func body(content: Content) -> some View {
        let s = elevation.shadow
        return content
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.celestialCard,
                                Color.celestialBackground.opacity(0.42),
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.white.opacity(0.055),
                                Color.clear,
                            ],
                            startPoint: .top,
                            endPoint: UnitPoint(x: 0.5, y: 0.42)
                        )
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .strokeBorder(
                        LinearGradient(
                            colors: [
                                Color.celestialStar.opacity(glowOpacity),
                                Color.celestialStar.opacity(0.06),
                                Color.white.opacity(0.04),
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1
                    )
            )
            .shadow(color: Color.black.opacity(s.opacity), radius: s.radius, y: s.y)
    }
}

extension View {
    func celestialCard(cornerRadius: CGFloat = 14, elevation: CelestialElevation = .medium) -> some View {
        modifier(CelestialCardModifier(cornerRadius: cornerRadius, elevation: elevation))
    }

    /// Large navigation titles — cheap gradient foreground.
    func celestialScreenTitle() -> some View {
        foregroundStyle(
            LinearGradient(
                colors: [Color.celestialStar, Color.celestialStar.opacity(0.72)],
                startPoint: .leading,
                endPoint: .trailing
            )
        )
    }
}

/// List / Form row fill: gradient + thin rim, **no shadow** (smooth scrolling).
struct CelestialListRowBackground: View {
    var cornerRadius: CGFloat = 12

    var body: some View {
        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
            .fill(
                LinearGradient(
                    colors: [Color.celestialCard, Color.celestialBackground.opacity(0.38)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .strokeBorder(Color.celestialStar.opacity(0.14), lineWidth: 1)
            )
    }
}

// MARK: - Screen backdrop (static layers only)

struct CelestialScreenBackdrop: View {
    var body: some View {
        ZStack {
            Color.celestialBackground

            RadialGradient(
                colors: [
                    Color.celestialStar.opacity(0.12),
                    Color.celestialBackground.opacity(0),
                ],
                center: .topTrailing,
                startRadius: 20,
                endRadius: 420
            )

            RadialGradient(
                colors: [
                    Color.celestialStar.opacity(0.06),
                    Color.clear,
                ],
                center: .bottom,
                startRadius: 40,
                endRadius: 360
            )

            LinearGradient(
                colors: [
                    Color.celestialStar.opacity(0.06),
                    Color.clear,
                ],
                startPoint: .top,
                endPoint: UnitPoint(x: 0.5, y: 0.35)
            )
        }
        .ignoresSafeArea()
    }
}

// MARK: - Forms (add / edit sheets)

struct CelestialFormSectionHeader: View {
    let title: String

    var body: some View {
        Text(title)
            .font(.caption.weight(.bold))
            .foregroundColor(.celestialStar)
            .textCase(nil)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

extension View {
    func celestialFormSurface() -> some View {
        self
            .scrollContentBackground(.hidden)
            .background(CelestialScreenBackdrop())
            .tint(Color.celestialStar)
            .preferredColorScheme(.dark)
            .listSectionSeparatorTint(.celestialStar.opacity(0.22))
    }
}
