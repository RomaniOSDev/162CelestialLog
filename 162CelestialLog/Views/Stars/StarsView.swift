//
//  StarsView.swift
//  162CelestialLog
//

import SwiftUI

struct StarsView: View {
    @ObservedObject var viewModel: CelestialLogViewModel
    @State private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            ZStack {
                CelestialScreenBackdrop()

                VStack(spacing: 0) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Stars")
                            .font(.largeTitle.weight(.bold))
                            .celestialScreenTitle()
                        Text("\(viewModel.filteredStars.count) shown")
                            .font(.caption.weight(.semibold))
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 4)

                    CelestialSearchBar(text: $viewModel.starSearchText, placeholder: "Search stars")
                        .padding(.horizontal, 16)
                        .padding(.bottom, 6)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            FilterChip(title: "All", isSelected: viewModel.selectedBrightness == nil, color: .celestialStar) {
                                viewModel.selectedBrightness = nil
                            }

                            ForEach(StarBrightness.allCases, id: \.self) { brightness in
                                FilterChip(
                                    title: brightness.description,
                                    isSelected: viewModel.selectedBrightness == brightness,
                                    color: .celestialStar
                                ) {
                                    viewModel.selectedBrightness = brightness
                                }
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                    .padding(.vertical, 6)

                    if viewModel.filteredStars.isEmpty {
                        CelestialEmptyState(
                            systemImage: "star.leadinghalf.filled",
                            title: "No stars match",
                            message: "Clear filters or add stars inside a constellation."
                        )
                        .padding(16)
                        Spacer(minLength: 0)
                    } else {
                        List {
                            ForEach(viewModel.filteredStars) { star in
                                Button {
                                    path.append(star.id)
                                } label: {
                                    StarDetailRow(star: star) {
                                        viewModel.toggleFavoriteStar(star)
                                    }
                                }
                                .buttonStyle(.plain)
                                .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
                                .listRowBackground(Color.clear)
                                .listRowSeparator(.hidden)
                                .swipeActions {
                                    Button(role: .destructive) {
                                        viewModel.deleteStar(star)
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }

                                    Button {
                                        viewModel.toggleFavoriteStar(star)
                                    } label: {
                                        Label("Favorite", systemImage: "star")
                                    }
                                    .tint(.celestialStar)
                                }
                            }
                        }
                        .listStyle(.plain)
                        .scrollContentBackground(.hidden)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(for: UUID.self) { id in
                StarDetailView(viewModel: viewModel, starId: id)
            }
        }
    }
}
