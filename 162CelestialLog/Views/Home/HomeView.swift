//
//  HomeView.swift
//  162CelestialLog
//

import SwiftUI

private enum HomeRoute: Hashable {
    case constellation(UUID)
    case observation(UUID)
}

struct HomeView: View {
    @ObservedObject var viewModel: CelestialLogViewModel
    @Binding var selectedTab: Int

    @State private var path = NavigationPath()
    @State private var showAddObservation = false
    @State private var showStats = false
    @State private var eventPeek: AstronomicalEvent?

    private var greetingTitle: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12: return "Good morning"
        case 12..<17: return "Good afternoon"
        case 17..<22: return "Good evening"
        default: return "Clear skies"
        }
    }

    private var greetingSubtitle: String {
        let c = viewModel.constellations.count
        let o = viewModel.observations.count
        return "You are tracking \(c) constellations and \(o) observations."
    }

    var body: some View {
        NavigationStack(path: $path) {
            ZStack(alignment: .bottomTrailing) {
                CelestialScreenBackdrop()

                ScrollView {
                    VStack(spacing: 22) {
                        HomeHeroBanner(title: greetingTitle, subtitle: greetingSubtitle)
                            .padding(.horizontal, 16)

                        LazyVGrid(
                            columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)],
                            spacing: 12
                        ) {
                            HomeMiniStatWidget(
                                title: "Constellations",
                                value: "\(viewModel.constellations.count)",
                                systemImage: "star.circle.fill"
                            ) {
                                selectedTab = 1
                            }

                            HomeMiniStatWidget(
                                title: "Stars",
                                value: "\(viewModel.totalStars)",
                                systemImage: "star.fill"
                            ) {
                                selectedTab = 2
                            }

                            HomeMiniStatWidget(
                                title: "Observations",
                                value: "\(viewModel.observations.count)",
                                systemImage: "binoculars.fill"
                            ) {
                                selectedTab = 3
                            }

                            HomeMiniStatWidget(
                                title: "Visible now",
                                value: viewModel.visibleNowCount,
                                systemImage: "moon.stars"
                            ) {
                                showStats = true
                            }
                        }
                        .padding(.horizontal, 16)

                        HStack(alignment: .top, spacing: 12) {
                            let moon = viewModel.homeMoonPhase
                            HomeMoonSkyWidget(symbol: moon.symbol, label: moon.label)

                            HomeNextEventWidget(
                                event: viewModel.nextUpcomingEvent,
                                upcomingCount: viewModel.upcomingEventsWithinTwoWeeks,
                                onOpenEvents: { selectedTab = 4 },
                                onOpenEvent: { eventPeek = $0 }
                            )
                        }
                        .padding(.horizontal, 16)

                        HomeQuickActionsGrid(selectedTab: $selectedTab, showAddObservation: { showAddObservation = true })
                            .padding(.horizontal, 16)

                        VStack(alignment: .leading, spacing: 12) {
                            CelestialSectionHeader(
                                title: "Visible now",
                                subtitle: "Seasonal picks",
                                trailing: "\(viewModel.seasonalConstellations.count)"
                            )

                            if viewModel.seasonalConstellations.isEmpty {
                                CelestialEmptyState(
                                    systemImage: "moon.stars",
                                    title: "Nothing seasonal yet",
                                    message: "Add constellations with visibility for the current season or “All year”."
                                )
                            } else {
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 14) {
                                        ForEach(viewModel.seasonalConstellations) { constellation in
                                            Button {
                                                path.append(HomeRoute.constellation(constellation.id))
                                            } label: {
                                                ConstellationCard(constellation: constellation)
                                            }
                                            .buttonStyle(.plain)
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 16)

                        VStack(alignment: .leading, spacing: 12) {
                            CelestialSectionHeader(
                                title: "Recent observations",
                                subtitle: "Latest entries",
                                trailing: viewModel.recentObservations.isEmpty ? nil : "\(viewModel.recentObservations.count)"
                            )

                            if viewModel.recentObservations.isEmpty {
                                CelestialEmptyState(
                                    systemImage: "binoculars",
                                    title: "No observations yet",
                                    message: "Log your first session with the + button."
                                )
                            } else {
                                LazyVStack(spacing: 10) {
                                    ForEach(viewModel.recentObservations) { observation in
                                        Button {
                                            path.append(HomeRoute.observation(observation.id))
                                        } label: {
                                            ObservationRow(observation: observation, showChevron: true)
                                        }
                                        .buttonStyle(.plain)
                                        .contextMenu {
                                            Button(role: .destructive) {
                                                viewModel.deleteObservation(observation)
                                            } label: {
                                                Label("Delete", systemImage: "trash")
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.bottom, 100)
                    }
                    .padding(.top, 8)
                }
                .refreshable {
                    viewModel.loadFromUserDefaults()
                }

                Button {
                    showAddObservation = true
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .symbolRenderingMode(.palette)
                        .foregroundStyle(Color.white, Color.celestialStar)
                        .font(.system(size: 56))
                        .shadow(color: Color.black.opacity(0.32), radius: 10, y: 5)
                }
                .padding(20)
                .accessibilityLabel("Add observation")
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showStats = true
                    } label: {
                        Image(systemName: "chart.bar.fill")
                            .foregroundColor(.celestialStar)
                            .font(.body.weight(.semibold))
                    }
                    .accessibilityLabel("Statistics")
                }
            }
            .sheet(isPresented: $showAddObservation) {
                NavigationStack {
                    AddObservationView(viewModel: viewModel)
                }
            }
            .sheet(isPresented: $showStats) {
                NavigationStack {
                    StatsView(viewModel: viewModel)
                        .toolbar {
                            ToolbarItem(placement: .cancellationAction) {
                                Button("Done") { showStats = false }
                            }
                        }
                }
            }
            .sheet(item: $eventPeek) { event in
                NavigationStack {
                    AddEventView(viewModel: viewModel, editing: event)
                }
            }
            .navigationDestination(for: HomeRoute.self) { route in
                switch route {
                case .constellation(let id):
                    ConstellationDetailView(viewModel: viewModel, constellationId: id)
                case .observation(let id):
                    ObservationDetailView(viewModel: viewModel, observationId: id)
                }
            }
        }
    }
}

#Preview {
    HomeView(viewModel: CelestialLogViewModel(), selectedTab: .constant(0))
}
