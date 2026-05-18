//
//  AddStarView.swift
//  162CelestialLog
//

import SwiftUI

struct AddStarView: View {
    @ObservedObject var viewModel: CelestialLogViewModel
    let constellationId: UUID
    var editing: Star?

    @Environment(\.dismiss) private var dismiss

    @State private var name: String = ""
    @State private var designation: String = ""
    @State private var brightness: StarBrightness = .magnitude3
    @State private var rightAscension: String = ""
    @State private var declination: String = ""
    @State private var distanceText: String = ""
    @State private var temperatureText: String = ""
    @State private var colorText: String = ""
    @State private var descriptionText: String = ""
    @State private var isFavorite: Bool = false

    private var isEditing: Bool { editing != nil }

    private var constellationName: String {
        viewModel.constellations.first { $0.id == constellationId }?.name ?? ""
    }

    var body: some View {
        Form {
            Section {
                TextField("Name", text: $name)
                    .foregroundColor(.white)
                TextField("Designation", text: $designation)
                    .foregroundColor(.white)
                Picker("Brightness", selection: $brightness) {
                    ForEach(StarBrightness.allCases, id: \.self) { b in
                        Text(b.description).tag(b)
                    }
                }
                .foregroundColor(.white)
            } header: {
                CelestialFormSectionHeader(title: "Star")
            }
            .listRowBackground(CelestialListRowBackground())

            Section {
                TextField("Right ascension", text: $rightAscension)
                    .foregroundColor(.white)
                TextField("Declination", text: $declination)
                    .foregroundColor(.white)
                TextField("Distance (light years)", text: $distanceText)
                    .foregroundColor(.white)
                    .keyboardType(.decimalPad)
                TextField("Temperature (K)", text: $temperatureText)
                    .foregroundColor(.white)
                    .keyboardType(.numberPad)
                TextField("Color label", text: $colorText)
                    .foregroundColor(.white)
            } header: {
                CelestialFormSectionHeader(title: "Catalog (optional)")
            }
            .listRowBackground(CelestialListRowBackground())

            Section {
                TextField("Description", text: $descriptionText, axis: .vertical)
                    .foregroundColor(.white)
                    .lineLimit(2...8)
            } header: {
                CelestialFormSectionHeader(title: "Notes")
            }
            .listRowBackground(CelestialListRowBackground())

            Section {
                Toggle("Favorite", isOn: $isFavorite)
                    .foregroundColor(.white)
            }
            .listRowBackground(CelestialListRowBackground())
        }
        .celestialFormSurface()
        .navigationTitle(isEditing ? "Edit star" : "New star")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { dismiss() }
                    .foregroundColor(.white.opacity(0.9))
            }
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") { save() }
                    .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
        }
        .onAppear {
            if let editing {
                name = editing.name
                designation = editing.designation
                brightness = editing.brightness
                rightAscension = editing.rightAscension ?? ""
                declination = editing.declination ?? ""
                distanceText = editing.distance.map { String($0) } ?? ""
                temperatureText = editing.temperature.map(String.init) ?? ""
                colorText = editing.color ?? ""
                descriptionText = editing.description ?? ""
                isFavorite = editing.isFavorite
            }
        }
    }

    private func save() {
        let distance = Double(distanceText.trimmingCharacters(in: .whitespacesAndNewlines))
        let temperature = Int(temperatureText.trimmingCharacters(in: .whitespacesAndNewlines))
        let ra = rightAscension.trimmingCharacters(in: .whitespacesAndNewlines)
        let dec = declination.trimmingCharacters(in: .whitespacesAndNewlines)
        let color = colorText.trimmingCharacters(in: .whitespacesAndNewlines)
        let desc = descriptionText.trimmingCharacters(in: .whitespacesAndNewlines)

        if let editing {
            var updated = editing
            updated.name = name
            updated.designation = designation
            updated.brightness = brightness
            updated.rightAscension = ra.isEmpty ? nil : ra
            updated.declination = dec.isEmpty ? nil : dec
            updated.distance = distance
            updated.temperature = temperature
            updated.color = color.isEmpty ? nil : color
            updated.description = desc.isEmpty ? nil : desc
            updated.isFavorite = isFavorite
            updated.constellationName = constellationName
            viewModel.updateStar(updated)
        } else {
            let star = Star(
                id: UUID(),
                name: name,
                designation: designation,
                brightness: brightness,
                constellationId: constellationId,
                constellationName: constellationName,
                rightAscension: ra.isEmpty ? nil : ra,
                declination: dec.isEmpty ? nil : dec,
                distance: distance,
                temperature: temperature,
                color: color.isEmpty ? nil : color,
                description: desc.isEmpty ? nil : desc,
                isFavorite: isFavorite
            )
            viewModel.addStar(star, to: constellationId)
        }
        dismiss()
    }
}
