//
//  HomeWidgets.swift
//  162CelestialLog
//

import SwiftUI

// MARK: - Hero

struct HomeHeroBanner: View {
    let title: String
    let subtitle: String

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Image("homeHero")
                .resizable()
                .scaledToFill()
                .frame(height: 200)
                .clipped()
                .overlay(
                    LinearGradient(
                        colors: [
                            Color.celestialBackground.opacity(0.1),
                            Color.celestialBackground.opacity(0.55),
                            Color.celestialBackground.opacity(0.92),
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .strokeBorder(Color.celestialStar.opacity(0.28), lineWidth: 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))

            VStack(alignment: .leading, spacing: 8) {
                Text(title)
                    .font(.largeTitle.weight(.bold))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.white, Color.celestialStar.opacity(0.92)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )

                Text(subtitle)
                    .font(.subheadline.weight(.medium))
                    .foregroundColor(.white.opacity(0.82))
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(20)
        }
        .shadow(color: Color.black.opacity(0.32), radius: 12, y: 6)
    }
}

// MARK: - Mini stat widget

struct HomeMiniStatWidget: View {
    let title: String
    let value: String
    let systemImage: String
    var accent: Color = .celestialStar
    var action: (() -> Void)?

    var body: some View {
        Group {
            if let action {
                Button(action: action) {
                    content
                }
                .buttonStyle(.plain)
            } else {
                content
            }
        }
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: systemImage)
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(accent, accent.opacity(0.45))
                    .symbolRenderingMode(.palette)
                Spacer()
                Image(systemName: "arrow.up.right")
                    .font(.caption.weight(.bold))
                    .foregroundColor(.white.opacity(action != nil ? 0.28 : 0))
            }
            Text(value)
                .font(.title.weight(.heavy))
                .foregroundColor(.white)
                .minimumScaleFactor(0.7)
                .lineLimit(1)
            Text(title.uppercased())
                .font(.caption2.weight(.bold))
                .tracking(0.8)
                .foregroundColor(.gray)
                .lineLimit(2)
        }
        .padding(14)
        .frame(maxWidth: .infinity, minHeight: 118, alignment: .leading)
        .celestialCard(cornerRadius: 16, elevation: .medium)
    }
}

// MARK: - Moon & sky widget

struct HomeMoonSkyWidget: View {
    let symbol: String
    let label: String

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Image("homeWidgetScope")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 72, height: 72)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .strokeBorder(Color.celestialStar.opacity(0.35), lineWidth: 1)
                    )

                Image(systemName: symbol)
                    .font(.title.weight(.bold))
                    .foregroundStyle(Color.white, Color.celestialStar.opacity(0.5))
                    .symbolRenderingMode(.palette)
                    .shadow(color: Color.black.opacity(0.35), radius: 2, y: 1)
                    .offset(x: 22, y: -22)
            }

            VStack(alignment: .leading, spacing: 6) {
                Text("Sky tonight")
                    .font(.caption.weight(.bold))
                    .foregroundColor(.celestialStar)
                    .textCase(.uppercase)
                Text(label)
                    .font(.headline.weight(.semibold))
                    .foregroundColor(.white)
                    .fixedSize(horizontal: false, vertical: true)
                Text("Planning tip — check transparency and wind before packing gear.")
                    .font(.caption2)
                    .foregroundColor(.gray)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
        .padding(14)
        .celestialCard(cornerRadius: 18, elevation: .medium)
    }
}

// MARK: - Next event widget

struct HomeNextEventWidget: View {
    let event: AstronomicalEvent?
    let upcomingCount: Int
    var onOpenEvents: () -> Void
    var onOpenEvent: ((AstronomicalEvent) -> Void)?

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                CelestialFormSectionHeader(title: "Next event")
                Spacer()
                Text("\(upcomingCount) in 14 days")
                    .font(.caption2.weight(.bold))
                    .foregroundColor(.celestialStar)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.celestialStar.opacity(0.12))
                    .clipShape(Capsule())
            }

            if let event {
                Button {
                    onOpenEvent?(event)
                } label: {
                    HStack(alignment: .top, spacing: 12) {
                        Image(systemName: "calendar.badge.clock")
                            .font(.title2)
                            .foregroundStyle(Color.celestialStar, Color.white.opacity(0.35))
                            .symbolRenderingMode(.palette)

                        VStack(alignment: .leading, spacing: 4) {
                            Text(event.name)
                                .font(.headline.weight(.bold))
                                .foregroundColor(.white)
                                .multilineTextAlignment(.leading)
                            Text(formattedShortDate(event.date))
                                .font(.subheadline.weight(.semibold))
                                .foregroundColor(.celestialStar)
                            Text(eventProximityLabel(for: event.date))
                                .font(.caption.weight(.semibold))
                                .foregroundColor(.gray)
                        }
                        Spacer(minLength: 0)
                        Image(systemName: "chevron.right")
                            .font(.caption.weight(.bold))
                            .foregroundColor(.white.opacity(0.28))
                    }
                }
                .buttonStyle(.plain)
            } else {
                Text("No upcoming events. Add showers, oppositions, or star parties.")
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Button(action: onOpenEvents) {
                Label("Open events", systemImage: "arrow.right.circle.fill")
                    .font(.subheadline.weight(.semibold))
                    .foregroundColor(.celestialStar)
            }
            .buttonStyle(.plain)
        }
        .padding(14)
        .celestialCard(cornerRadius: 18, elevation: .medium)
    }
}

// MARK: - Quick actions

struct HomeQuickActionsGrid: View {
    @Binding var selectedTab: Int
    var showAddObservation: () -> Void

    private let columns = [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            CelestialSectionHeader(title: "Shortcuts", subtitle: "Jump to a workspace", trailing: nil)

            LazyVGrid(columns: columns, spacing: 12) {
                HomeActionTile(
                    title: "Log observation",
                    subtitle: "Add a session",
                    systemImage: "binoculars.fill",
                    assetName: nil
                ) {
                    showAddObservation()
                }

                HomeActionTile(
                    title: "Constellations",
                    subtitle: "Browse catalog",
                    systemImage: "star.circle.fill",
                    assetName: "homeWidgetScope"
                ) {
                    selectedTab = 1
                }

                HomeActionTile(
                    title: "Stars",
                    subtitle: "Filter & favorites",
                    systemImage: "star.fill",
                    assetName: nil
                ) {
                    selectedTab = 2
                }

                HomeActionTile(
                    title: "Events",
                    subtitle: "Reminders",
                    systemImage: "calendar",
                    assetName: nil
                ) {
                    selectedTab = 4
                }
            }
        }
    }
}

private struct HomeActionTile: View {
    let title: String
    let subtitle: String
    let systemImage: String
    var assetName: String?
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack(alignment: .bottomTrailing) {
                VStack(alignment: .leading, spacing: 8) {
                    Image(systemName: systemImage)
                        .font(.title2.weight(.semibold))
                        .foregroundStyle(Color.celestialStar, Color.celestialStar.opacity(0.35))
                        .symbolRenderingMode(.palette)
                    Text(title)
                        .font(.headline.weight(.bold))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.leading)
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                if let assetName {
                    Image(assetName)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 56, height: 56)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        .opacity(0.55)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .strokeBorder(Color.celestialStar.opacity(0.25), lineWidth: 1)
                        )
                }
            }
            .padding(14)
            .frame(maxWidth: .infinity, minHeight: 120, alignment: .leading)
            .celestialCard(cornerRadius: 16, elevation: .medium)
        }
        .buttonStyle(.plain)
    }
}
