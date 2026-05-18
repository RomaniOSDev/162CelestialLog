//
//  AddConstellationView.swift
//  162CelestialLog
//

import SwiftUI

struct AddConstellationView: View {
    @ObservedObject var viewModel: CelestialLogViewModel
    var editing: Constellation?

    @Environment(\.dismiss) private var dismiss

    @State private var name: String = ""
    @State private var latinName: String = ""
    @State private var abbreviation: String = ""
    @State private var hemisphere: Hemisphere = .northern
    @State private var visibility: Visibility = .allYear
    @State private var descriptionText: String = ""
    @State private var mythology: String = ""
    @State private var brightestStar: String = ""
    @State private var areaText: String = ""
    @State private var isFavorite: Bool = false

    private var isEditing: Bool { editing != nil }

    var body: some View {
        Form {
            Section {
                TextField("Name", text: $name)
                    .foregroundColor(.white)
                TextField("Latin name", text: $latinName)
                    .foregroundColor(.white)
                TextField("IAU abbreviation", text: $abbreviation)
                    .foregroundColor(.white)
            } header: {
                CelestialFormSectionHeader(title: "Identity")
            }
            .listRowBackground(CelestialListRowBackground())

            Section {
                Picker("Hemisphere", selection: $hemisphere) {
                    ForEach(Hemisphere.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                }
                .foregroundColor(.white)
                Picker("Visibility", selection: $visibility) {
                    ForEach(Visibility.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                }
                .foregroundColor(.white)
            } header: {
                CelestialFormSectionHeader(title: "Sky")
            }
            .listRowBackground(CelestialListRowBackground())

            Section {
                TextField("Description", text: $descriptionText, axis: .vertical)
                    .foregroundColor(.white)
                    .lineLimit(3...8)
                TextField("Mythology (optional)", text: $mythology, axis: .vertical)
                    .foregroundColor(.white)
                    .lineLimit(2...8)
                TextField("Brightest star (optional)", text: $brightestStar)
                    .foregroundColor(.white)
                TextField("Area in square degrees (optional)", text: $areaText)
                    .foregroundColor(.white)
                    .keyboardType(.numberPad)
            } header: {
                CelestialFormSectionHeader(title: "Details")
            }
            .listRowBackground(CelestialListRowBackground())

            Section {
                Toggle("Favorite", isOn: $isFavorite)
                    .foregroundColor(.white)
            }
            .listRowBackground(CelestialListRowBackground())
        }
        .celestialFormSurface()
        .navigationTitle(isEditing ? "Edit constellation" : "New constellation")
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
                latinName = editing.latinName
                abbreviation = editing.abbreviation
                hemisphere = editing.hemisphere
                visibility = editing.visibility
                descriptionText = editing.description
                mythology = editing.mythology ?? ""
                brightestStar = editing.brightestStar ?? ""
                areaText = editing.area.map(String.init) ?? ""
                isFavorite = editing.isFavorite
            }
        }
    }

    private func save() {
        let area = Int(areaText.trimmingCharacters(in: .whitespacesAndNewlines))
        let myth = mythology.trimmingCharacters(in: .whitespacesAndNewlines)
        let bright = brightestStar.trimmingCharacters(in: .whitespacesAndNewlines)

        if let editing {
            var updated = editing
            updated.name = name
            updated.latinName = latinName
            updated.abbreviation = abbreviation
            updated.hemisphere = hemisphere
            updated.visibility = visibility
            updated.description = descriptionText
            updated.mythology = myth.isEmpty ? nil : myth
            updated.brightestStar = bright.isEmpty ? nil : bright
            updated.area = area
            updated.isFavorite = isFavorite
            viewModel.updateConstellation(updated)
        } else {
            let constellation = Constellation(
                id: UUID(),
                name: name,
                latinName: latinName,
                abbreviation: abbreviation,
                hemisphere: hemisphere,
                visibility: visibility,
                description: descriptionText,
                mythology: myth.isEmpty ? nil : myth,
                brightestStar: bright.isEmpty ? nil : bright,
                area: area,
                stars: [],
                isFavorite: isFavorite,
                createdAt: Date()
            )
            viewModel.addConstellation(constellation)
        }
        dismiss()
    }
}
