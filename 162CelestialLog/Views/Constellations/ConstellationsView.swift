//
//  ConstellationsView.swift
//  162CelestialLog
//

import SwiftUI

struct ConstellationsView: View {
    @ObservedObject var viewModel: CelestialLogViewModel
    @State private var showAddConstellation = false
    @State private var favoritesOnTop = false

    private var gridConstellations: [Constellation] {
        var list = viewModel.filteredConstellations
        if favoritesOnTop {
            list.sort { lhs, rhs in
                if lhs.isFavorite != rhs.isFavorite {
                    return lhs.isFavorite && !rhs.isFavorite
                }
                return lhs.name.localizedCaseInsensitiveCompare(rhs.name) == .orderedAscending
            }
        }
        return list
    }

    var body: some View {
        NavigationStack {
            ZStack {
                CelestialScreenBackdrop()

                VStack(spacing: 0) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Constellations")
                            .font(.largeTitle.weight(.bold))
                            .celestialScreenTitle()
                        Text("\(gridConstellations.count) in catalog")
                            .font(.caption.weight(.semibold))
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 4)

                    CelestialSearchBar(text: $viewModel.constellationSearchText, placeholder: "Search constellations")
                        .padding(.horizontal, 16)
                        .padding(.bottom, 6)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            FilterChip(title: "All", isSelected: viewModel.selectedHemisphere == nil, color: .celestialStar) {
                                viewModel.selectedHemisphere = nil
                            }

                            ForEach(Hemisphere.allCases, id: \.self) { hemisphere in
                                FilterChip(
                                    title: hemisphere.rawValue,
                                    isSelected: viewModel.selectedHemisphere == hemisphere,
                                    color: .celestialStar
                                ) {
                                    viewModel.selectedHemisphere = hemisphere
                                }
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                    .padding(.vertical, 6)

                    if gridConstellations.isEmpty {
                        CelestialEmptyState(
                            systemImage: "star.circle",
                            title: "No matches",
                            message: "Try another hemisphere filter or clear the search field."
                        )
                        .padding(16)
                        Spacer(minLength: 0)
                    } else {
                        ScrollView {
                            LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)], spacing: 12) {
                                ForEach(gridConstellations) { constellation in
                                    NavigationLink(value: constellation) {
                                        ConstellationDetailCard(constellation: constellation)
                                    }
                                    .buttonStyle(.plain)
                                    .contextMenu {
                                        Button(role: .destructive) {
                                            viewModel.deleteConstellation(constellation)
                                        } label: {
                                            Label("Delete", systemImage: "trash")
                                        }

                                        Button {
                                            viewModel.toggleFavoriteConstellation(constellation)
                                        } label: {
                                            Label("Favorite", systemImage: "star")
                                        }
                                    }
                                }
                            }
                            .padding(16)
                            .padding(.bottom, 24)
                        }
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        favoritesOnTop.toggle()
                    } label: {
                        Image(systemName: favoritesOnTop ? "star.circle.fill" : "star.circle")
                            .foregroundColor(.celestialStar)
                            .font(.body.weight(.semibold))
                    }
                    .accessibilityLabel(favoritesOnTop ? "Show alphabetical" : "Favorites on top")
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showAddConstellation = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(.celestialStar)
                            .font(.title3)
                    }
                    .accessibilityLabel("Add constellation")
                }
            }
            .sheet(isPresented: $showAddConstellation) {
                NavigationStack {
                    AddConstellationView(viewModel: viewModel)
                }
            }
            .navigationDestination(for: Constellation.self) { constellation in
                ConstellationDetailView(viewModel: viewModel, constellationId: constellation.id)
            }
        }
    }
}
