//
//  AddEventView.swift
//  162CelestialLog
//

import SwiftUI

struct AddEventView: View {
    @ObservedObject var viewModel: CelestialLogViewModel
    var editing: AstronomicalEvent?

    @Environment(\.dismiss) private var dismiss

    @State private var name: String = ""
    @State private var date: Date = .now
    @State private var descriptionText: String = ""
    @State private var visibility: String = ""
    @State private var isNotified: Bool = false

    private var isEditing: Bool { editing != nil }

    var body: some View {
        Form {
            Section {
                TextField("Name", text: $name)
                    .foregroundColor(.white)
                DatePicker("Date", selection: $date)
                    .foregroundColor(.white)
            } header: {
                CelestialFormSectionHeader(title: "Event")
            }
            .listRowBackground(CelestialListRowBackground())

            Section {
                TextField("Description", text: $descriptionText, axis: .vertical)
                    .foregroundColor(.white)
                    .lineLimit(3...10)
                TextField("Visibility notes (optional)", text: $visibility)
                    .foregroundColor(.white)
            } header: {
                CelestialFormSectionHeader(title: "Details")
            }
            .listRowBackground(CelestialListRowBackground())

            Section {
                Toggle("Schedule reminder", isOn: $isNotified)
                    .foregroundColor(.white)
            }
            .listRowBackground(CelestialListRowBackground())
        }
        .celestialFormSurface()
        .navigationTitle(isEditing ? "Edit event" : "New event")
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
                date = editing.date
                descriptionText = editing.description
                visibility = editing.visibility ?? ""
                isNotified = editing.isNotified
            }
        }
    }

    private func save() {
        let vis = visibility.trimmingCharacters(in: .whitespacesAndNewlines)
        if let editing {
            var updated = editing
            updated.name = name
            updated.date = date
            updated.description = descriptionText
            updated.visibility = vis.isEmpty ? nil : vis
            updated.isNotified = isNotified
            viewModel.updateEvent(updated)
        } else {
            let event = AstronomicalEvent(
                id: UUID(),
                name: name,
                date: date,
                description: descriptionText,
                visibility: vis.isEmpty ? nil : vis,
                isNotified: isNotified
            )
            viewModel.addEvent(event)
        }
        dismiss()
    }
}
