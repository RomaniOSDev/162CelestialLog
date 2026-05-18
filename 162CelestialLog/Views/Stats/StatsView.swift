//
//  StatsView.swift
//  162CelestialLog
//

import SwiftUI

struct StatsView: View {
    @ObservedObject var viewModel: CelestialLogViewModel

    private var totalConstellations: Int {
        max(viewModel.constellations.count, 1)
    }

    var body: some View {
        ZStack {
            CelestialScreenBackdrop()

            ScrollView {
                VStack(spacing: 20) {
                    Text("Statistics")
                        .font(.largeTitle.weight(.bold))
                        .celestialScreenTitle()
                        .frame(maxWidth: .infinity, alignment: .leading)

                    LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)], spacing: 12) {
                        StatCard(
                            title: "Total constellations",
                            value: "\(viewModel.constellations.count)",
                            icon: "star.circle.fill",
                            color: .celestialStar
                        )

                        StatCard(
                            title: "Total stars",
                            value: "\(viewModel.totalStars)",
                            icon: "star.fill",
                            color: .celestialStar
                        )

                        StatCard(
                            title: "Observations",
                            value: "\(viewModel.observations.count)",
                            icon: "binoculars.fill",
                            color: .celestialStar
                        )

                        StatCard(
                            title: "Events",
                            value: "\(viewModel.events.count)",
                            icon: "calendar",
                            color: .celestialStar
                        )
                    }

                    VStack(alignment: .leading, spacing: 14) {
                        CelestialSectionHeader(
                            title: "By hemisphere",
                            subtitle: "Share of your catalog"
                        )

                        ForEach(viewModel.hemisphereStats) { stat in
                            HemisphereBarRow(
                                name: stat.name,
                                icon: stat.icon,
                                count: stat.count,
                                fraction: CGFloat(stat.count) / CGFloat(totalConstellations)
                            )
                        }
                    }
                    .padding(16)
                    .celestialCard(cornerRadius: 16, elevation: .medium)

                    VStack(alignment: .leading, spacing: 14) {
                        CelestialSectionHeader(
                            title: "Most observed",
                            subtitle: "From your observation log"
                        )

                        if viewModel.topObservedConstellations.isEmpty {
                            Text("No observations yet.")
                                .foregroundColor(.gray)
                                .font(.subheadline)
                        } else {
                            ForEach(Array(viewModel.topObservedConstellations.enumerated()), id: \.offset) { index, stat in
                                ObservedRankRow(rank: index + 1, name: stat.name, count: stat.count)
                            }
                        }
                    }
                    .padding(16)
                    .celestialCard(cornerRadius: 16, elevation: .medium)
                }
                .padding(16)
                .padding(.bottom, 28)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Rows

private struct HemisphereBarRow: View {
    let name: String
    let icon: String
    let count: Int
    let fraction: CGFloat

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 10) {
                Image(systemName: icon)
                    .foregroundColor(.celestialStar)
                    .frame(width: 22)
                Text(name)
                    .foregroundColor(.white)
                    .font(.subheadline.weight(.medium))
                    .lineLimit(2)
                Spacer(minLength: 8)
                Text("\(count)")
                    .font(.subheadline.weight(.heavy))
                    .foregroundColor(.celestialStar)
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.celestialBackground.opacity(0.65))
                    Capsule()
                        .fill(
                            LinearGradient(
                                colors: [Color.celestialStar.opacity(0.95), Color.celestialStar.opacity(0.45)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: max(10, geo.size.width * min(1, fraction)))
                }
                .overlay(
                    Capsule()
                        .strokeBorder(Color.celestialStar.opacity(0.2), lineWidth: 0.5)
                )
            }
            .frame(height: 9)
        }
        .padding(.vertical, 4)
    }
}

private struct ObservedRankRow: View {
    let rank: Int
    let name: String
    let count: Int

    var body: some View {
        HStack(spacing: 12) {
            Text("\(rank)")
                .font(.caption.weight(.heavy))
                .foregroundColor(.celestialBackground)
                .frame(width: 26, height: 26)
                .background(
                    Circle()
                        .fill(Color.celestialStar.opacity(rank == 1 ? 1.0 : 0.55))
                )
            Text(name)
                .foregroundColor(.white)
                .font(.subheadline.weight(.medium))
                .lineLimit(2)
            Spacer(minLength: 8)
            Text("\(count)×")
                .font(.subheadline.weight(.bold))
                .foregroundColor(.celestialStar)
        }
        .padding(.vertical, 6)
        .padding(.horizontal, 4)
        .background(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.celestialBackground.opacity(0.55),
                            Color.celestialCard.opacity(0.4),
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .strokeBorder(Color.celestialStar.opacity(0.12), lineWidth: 1)
        )
    }
}
