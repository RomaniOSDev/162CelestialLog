//
//  ObservationsView.swift
//  162CelestialLog
//

import SwiftUI

struct ObservationsView: View {
    @ObservedObject var viewModel: CelestialLogViewModel
    @State private var showAdd = false
    @State private var path = NavigationPath()
    @State private var newestFirst = true

    private var sortedObservations: [Observation] {
        let list = viewModel.observations
        return list.sorted { a, b in
            newestFirst ? (a.date > b.date) : (a.date < b.date)
        }
    }

    var body: some View {
        NavigationStack(path: $path) {
            ZStack {
                CelestialScreenBackdrop()

                VStack(spacing: 0) {
                    HStack(alignment: .firstTextBaseline) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Observations")
                                .font(.largeTitle.weight(.bold))
                                .celestialScreenTitle()
                            Text("\(viewModel.observations.count) logged")
                                .font(.caption.weight(.semibold))
                                .foregroundColor(.gray)
                        }
                        Spacer()
                        Menu {
                            Button("Newest first") { newestFirst = true }
                            Button("Oldest first") { newestFirst = false }
                        } label: {
                            Label("Sort", systemImage: "arrow.up.arrow.down.circle.fill")
                                .font(.title3)
                                .foregroundColor(.celestialStar)
                                .labelStyle(.iconOnly)
                        }
                        .accessibilityLabel("Sort observations")
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 10)

                    if sortedObservations.isEmpty {
                        CelestialEmptyState(
                            systemImage: "binoculars",
                            title: "Your log is empty",
                            message: "Record what you saw — object, place, gear, and sky quality."
                        )
                        .padding(16)
                        Spacer(minLength: 0)
                    } else {
                        List {
                            ForEach(sortedObservations) { observation in
                                Button {
                                    path.append(observation.id)
                                } label: {
                                    ObservationCard(observation: observation, showChevron: true)
                                }
                                .buttonStyle(.plain)
                                .listRowInsets(EdgeInsets(top: 7, leading: 16, bottom: 7, trailing: 16))
                                .listRowBackground(Color.clear)
                                .listRowSeparator(.hidden)
                                .swipeActions {
                                    Button(role: .destructive) {
                                        viewModel.deleteObservation(observation)
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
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
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showAdd = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(.celestialStar)
                            .font(.title3)
                    }
                    .accessibilityLabel("Add observation")
                }
            }
            .sheet(isPresented: $showAdd) {
                NavigationStack {
                    AddObservationView(viewModel: viewModel)
                }
            }
            .navigationDestination(for: UUID.self) { id in
                ObservationDetailView(viewModel: viewModel, observationId: id)
            }
        }
    }
}
