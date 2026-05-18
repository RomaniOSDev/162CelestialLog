//
//  CelestialSearchBar.swift
//  162CelestialLog
//

import SwiftUI

struct CelestialSearchBar: View {
    @Binding var text: String
    let placeholder: String

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(Color.celestialStar, Color.celestialStar.opacity(0.5))
                .font(.body.weight(.semibold))

            TextField(placeholder, text: $text)
                .foregroundColor(.white)
                .tint(.celestialStar)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

            if !text.isEmpty {
                Button {
                    text = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.white.opacity(0.35), .white.opacity(0.2))
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Clear search")
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .celestialCard(cornerRadius: 12, elevation: .subtle)
    }
}
