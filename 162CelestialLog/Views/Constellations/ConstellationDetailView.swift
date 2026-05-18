//
//  ConstellationDetailView.swift
//  162CelestialLog
//

import SwiftUI

struct ConstellationDetailView: View {
    @ObservedObject var viewModel: CelestialLogViewModel
    let constellationId: UUID

    @State private var showAddStar = false
    @State private var showEditConstellation = false

    private var constellation: Constellation? {
        viewModel.constellations.first { $0.id == constellationId }
    }

    var body: some View {
        ZStack {
            CelestialScreenBackdrop()

            if let constellation {
                ScrollView {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text(constellation.name)
                                .font(.largeTitle)
                                .bold()
                                .foregroundColor(.white)

                            Spacer()

                            if constellation.isFavorite {
                                Image(systemName: "star.fill")
                                    .foregroundColor(.celestialStar)
                            }
                        }

                        Text(constellation.latinName)
                            .font(.title3)
                            .foregroundColor(.celestialStar)

                        Text(constellation.abbreviation)
                            .font(.headline)
                            .foregroundColor(.gray)

                        HStack {
                            Image(systemName: constellation.hemisphere.icon)
                                .foregroundColor(.celestialStar)
                            Text(constellation.hemisphere.rawValue)
                                .foregroundColor(.gray)

                            Spacer()

                            Image(systemName: constellation.visibility.icon)
                                .foregroundColor(.celestialStar)
                            Text(constellation.visibility.rawValue)
                                .foregroundColor(.gray)
                        }
                        .font(.caption)

                        Rectangle()
                            .fill(
                                LinearGradient(
                                    colors: [Color.celestialStar.opacity(0.4), Color.celestialStar.opacity(0.05)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .frame(height: 1)
                            .padding(.top, 4)
                    }
                    .padding()

                    VStack(alignment: .leading) {
                        Text("Description")
                            .font(.headline)
                            .foregroundColor(.celestialStar)

                        Text(constellation.description)
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .celestialCard(cornerRadius: 12, elevation: .subtle)
                    }
                    .padding(.horizontal)

                    if let mythology = constellation.mythology {
                        VStack(alignment: .leading) {
                            Text("Mythology")
                                .font(.headline)
                                .foregroundColor(.celestialStar)

                            Text(mythology)
                                .foregroundColor(.white)
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .celestialCard(cornerRadius: 12, elevation: .subtle)
                        }
                        .padding(.horizontal)
                    }

                    VStack(alignment: .leading) {
                        Text("Stars")
                            .font(.headline)
                            .foregroundColor(.celestialStar)
                            .padding(.horizontal)

                        ForEach(constellation.stars) { star in
                            NavigationLink(value: star) {
                                StarRow(star: star)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical)
                }
            } else {
                Text("Constellation not found.")
                    .foregroundColor(.gray)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                HStack {
                    Button {
                        showAddStar = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(.celestialStar)
                    }
                    .accessibilityLabel("Add star")

                    if constellation != nil {
                        Button {
                            showEditConstellation = true
                        } label: {
                            Image(systemName: "pencil.circle.fill")
                                .foregroundColor(.celestialStar)
                        }
                        .accessibilityLabel("Edit constellation")
                    }
                }
            }
        }
        .sheet(isPresented: $showAddStar) {
            NavigationStack {
                AddStarView(viewModel: viewModel, constellationId: constellationId)
            }
        }
        .sheet(isPresented: $showEditConstellation) {
            if let constellation {
                NavigationStack {
                    AddConstellationView(viewModel: viewModel, editing: constellation)
                }
            }
        }
        .navigationDestination(for: Star.self) { star in
            StarDetailView(viewModel: viewModel, starId: star.id)
        }
    }
}
