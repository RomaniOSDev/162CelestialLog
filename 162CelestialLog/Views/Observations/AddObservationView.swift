//
//  AddObservationView.swift
//  162CelestialLog
//

import SwiftUI

struct AddObservationView: View {
    @ObservedObject var viewModel: CelestialLogViewModel
    var editing: Observation?

    @Environment(\.dismiss) private var dismiss

    @State private var date: Date = .now
    @State private var selectedConstellationId: UUID?
    @State private var starName: String = ""
    @State private var selectedStarId: UUID?
    @State private var location: String = ""
    @State private var equipment: String = ""
    @State private var conditions: String = ""
    @State private var notes: String = ""
    @State private var rating: Int = 0
    @State private var isFavorite: Bool = false

    private var isEditing: Bool { editing != nil }

    private var selectedConstellation: Constellation? {
        guard let selectedConstellationId else { return nil }
        return viewModel.constellations.first { $0.id == selectedConstellationId }
    }

    var body: some View {
        Form {
            Section {
                DatePicker("Date", selection: $date)
                    .foregroundColor(.white)
            } header: {
                CelestialFormSectionHeader(title: "When")
            }
            .listRowBackground(CelestialListRowBackground())

            Section {
                Picker("Constellation", selection: $selectedConstellationId) {
                    Text("Select").tag(Optional<UUID>.none)
                    ForEach(viewModel.constellations.sorted { $0.name < $1.name }) { c in
                        Text(c.name).tag(Optional(c.id))
                    }
                }
                .foregroundColor(.white)

                TextField("Star name", text: $starName)
                    .foregroundColor(.white)

                if let stars = selectedConstellation?.stars, !stars.isEmpty {
                    Picker("Linked star (optional)", selection: $selectedStarId) {
                        Text("None").tag(Optional<UUID>.none)
                        ForEach(stars) { s in
                            Text(s.name).tag(Optional(s.id))
                        }
                    }
                    .foregroundColor(.white)
                }
            } header: {
                CelestialFormSectionHeader(title: "Target")
            }
            .listRowBackground(CelestialListRowBackground())

            Section {
                TextField("Location", text: $location)
                    .foregroundColor(.white)
                TextField("Equipment", text: $equipment)
                    .foregroundColor(.white)
                TextField("Conditions", text: $conditions, axis: .vertical)
                    .foregroundColor(.white)
                    .lineLimit(2...6)
            } header: {
                CelestialFormSectionHeader(title: "Session")
            }
            .listRowBackground(CelestialListRowBackground())

            Section {
                TextField("Notes", text: $notes, axis: .vertical)
                    .foregroundColor(.white)
                    .lineLimit(2...8)
            } header: {
                CelestialFormSectionHeader(title: "Notes")
            }
            .listRowBackground(CelestialListRowBackground())

            Section {
                Picker("Stars", selection: $rating) {
                    Text("None").tag(0)
                    ForEach(1...5, id: \.self) { value in
                        Text("\(value)").tag(value)
                    }
                }
                .pickerStyle(.segmented)
            } header: {
                CelestialFormSectionHeader(title: "Rating")
            }
            .listRowBackground(CelestialListRowBackground())

            Section {
                Toggle("Favorite", isOn: $isFavorite)
                    .foregroundColor(.white)
            }
            .listRowBackground(CelestialListRowBackground())
        }
        .celestialFormSurface()
        .navigationTitle(isEditing ? "Edit observation" : "New observation")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { dismiss() }
                    .foregroundColor(.white.opacity(0.9))
            }
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") { save() }
                    .disabled(!canSave)
            }
        }
        .onAppear {
            if let editing {
                date = editing.date
                selectedConstellationId = editing.constellationId
                starName = editing.starName
                selectedStarId = editing.starId
                location = editing.location ?? ""
                equipment = editing.equipment ?? ""
                conditions = editing.conditions ?? ""
                notes = editing.notes ?? ""
                rating = editing.rating ?? 0
                isFavorite = editing.isFavorite
            } else if selectedConstellationId == nil {
                selectedConstellationId = viewModel.constellations.sorted { $0.name < $1.name }.first?.id
            }
        }
        .onChange(of: selectedStarId) { newValue in
            guard let newValue,
                  let star = selectedConstellation?.stars.first(where: { $0.id == newValue }) else { return }
            starName = star.name
        }
    }

    private var canSave: Bool {
        guard selectedConstellationId != nil else { return false }
        return !starName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    private func save() {
        guard let constellationId = selectedConstellationId,
              let constellation = viewModel.constellations.first(where: { $0.id == constellationId }) else { return }

        let trimmedStar = starName.trimmingCharacters(in: .whitespacesAndNewlines)
        let ratingValue: Int? = rating == 0 ? nil : rating

        if let editing {
            var updated = editing
            updated.date = date
            updated.starId = selectedStarId
            updated.starName = trimmedStar
            updated.constellationId = constellation.id
            updated.constellationName = constellation.name
            updated.location = location.nilIfEmpty
            updated.equipment = equipment.nilIfEmpty
            updated.conditions = conditions.nilIfEmpty
            updated.notes = notes.nilIfEmpty
            updated.rating = ratingValue
            updated.isFavorite = isFavorite
            viewModel.updateObservation(updated)
        } else {
            let observation = Observation(
                id: UUID(),
                date: date,
                starId: selectedStarId,
                starName: trimmedStar,
                constellationId: constellation.id,
                constellationName: constellation.name,
                location: location.nilIfEmpty,
                equipment: equipment.nilIfEmpty,
                conditions: conditions.nilIfEmpty,
                notes: notes.nilIfEmpty,
                rating: ratingValue,
                isFavorite: isFavorite
            )
            viewModel.addObservation(observation)
        }
        dismiss()
    }
}

private extension String {
    var nilIfEmpty: String? {
        let t = trimmingCharacters(in: .whitespacesAndNewlines)
        return t.isEmpty ? nil : t
    }
}
