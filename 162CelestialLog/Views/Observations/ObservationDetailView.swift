//
//  ObservationDetailView.swift
//  162CelestialLog
//

import SwiftUI

struct ObservationDetailView: View {
    @ObservedObject var viewModel: CelestialLogViewModel
    let observationId: UUID

    @State private var showEdit = false

    private var observation: Observation? {
        viewModel.observations.first { $0.id == observationId }
    }

    var body: some View {
        ZStack {
            CelestialScreenBackdrop()

            if let observation {
                List {
                    Section {
                        VStack(alignment: .leading, spacing: 8) {
                            Text(observation.starName)
                                .font(.title2)
                                .bold()
                                .foregroundColor(.white)
                            Text(observation.constellationName)
                                .foregroundColor(.celestialStar)
                            Text(formattedDate(observation.date))
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        .listRowBackground(CelestialListRowBackground())
                    }

                    if let location = observation.location {
                        Section("Location") {
                            Text(location)
                                .foregroundColor(.white)
                                .listRowBackground(CelestialListRowBackground())
                        }
                    }

                    if let equipment = observation.equipment {
                        Section("Equipment") {
                            Text(equipment)
                                .foregroundColor(.white)
                                .listRowBackground(CelestialListRowBackground())
                        }
                    }

                    if let conditions = observation.conditions {
                        Section("Conditions") {
                            Text(conditions)
                                .foregroundColor(.white)
                                .listRowBackground(CelestialListRowBackground())
                        }
                    }

                    if let notes = observation.notes {
                        Section("Notes") {
                            Text(notes)
                                .foregroundColor(.white)
                                .listRowBackground(CelestialListRowBackground())
                        }
                    }

                    if let rating = observation.rating {
                        Section("Rating") {
                            HStack {
                                ForEach(1...rating, id: \.self) { _ in
                                    Image(systemName: "star.fill")
                                        .foregroundColor(.celestialStar)
                                }
                            }
                            .listRowBackground(CelestialListRowBackground())
                        }
                    }
                }
                .scrollContentBackground(.hidden)
            } else {
                Text("Observation not found.")
                    .foregroundColor(.gray)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if observation != nil {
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
            if let observation {
                NavigationStack {
                    AddObservationView(viewModel: viewModel, editing: observation)
                }
            }
        }
    }
}
