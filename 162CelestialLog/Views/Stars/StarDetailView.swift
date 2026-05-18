//
//  StarDetailView.swift
//  162CelestialLog
//

import SwiftUI

struct StarDetailView: View {
    @ObservedObject var viewModel: CelestialLogViewModel
    let starId: UUID

    @State private var showEdit = false

    private var star: Star? {
        viewModel.constellations.flatMap { $0.stars }.first { $0.id == starId }
    }

    var body: some View {
        ZStack {
            CelestialScreenBackdrop()

            if let star {
                List {
                    Section {
                        HStack {
                            Image(systemName: star.brightness.icon)
                                .foregroundColor(star.brightness.starTint)
                                .font(.largeTitle)
                            VStack(alignment: .leading, spacing: 4) {
                                Text(star.name)
                                    .font(.title2)
                                    .bold()
                                    .foregroundColor(.white)
                                Text(star.constellationName)
                                    .foregroundColor(.celestialStar)
                            }
                        }
                        .listRowBackground(CelestialListRowBackground())
                    }

                    Section("Brightness") {
                        Text(star.brightness.description)
                            .foregroundColor(.white)
                            .listRowBackground(CelestialListRowBackground())
                    }

                    if !star.designation.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                        Section("Designation") {
                            Text(star.designation)
                                .foregroundColor(.white)
                                .listRowBackground(CelestialListRowBackground())
                        }
                    }

                    if star.rightAscension != nil || star.declination != nil {
                        Section("Coordinates") {
                            if let ra = star.rightAscension {
                                LabeledContent("RA", value: ra)
                            }
                            if let dec = star.declination {
                                LabeledContent("Dec", value: dec)
                            }
                        }
                        .listRowBackground(CelestialListRowBackground())
                    }

                    if let distance = star.distance {
                        Section("Distance") {
                            Text("\(Int(distance)) light years")
                                .foregroundColor(.white)
                                .listRowBackground(CelestialListRowBackground())
                        }
                    }

                    if let temperature = star.temperature {
                        Section("Temperature") {
                            Text("\(temperature) K")
                                .foregroundColor(.white)
                                .listRowBackground(CelestialListRowBackground())
                        }
                    }

                    if let color = star.color {
                        Section("Color") {
                            Text(color)
                                .foregroundColor(.white)
                                .listRowBackground(CelestialListRowBackground())
                        }
                    }

                    if let description = star.description {
                        Section("Notes") {
                            Text(description)
                                .foregroundColor(.white)
                                .listRowBackground(CelestialListRowBackground())
                        }
                    }
                }
                .scrollContentBackground(.hidden)
            } else {
                Text("Star not found.")
                    .foregroundColor(.gray)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if star != nil {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showEdit = true
                    } label: {
                        Image(systemName: "pencil.circle.fill")
                            .foregroundColor(.celestialStar)
                    }
                }
            }
        }
        .sheet(isPresented: $showEdit) {
            if let star {
                NavigationStack {
                    AddStarView(viewModel: viewModel, constellationId: star.constellationId, editing: star)
                }
            }
        }
    }
}
