//
//  SettingsView.swift
//  162CelestialLog
//

import SwiftUI

struct SettingsView: View {
    @StateObject private var settingsViewModel = SettingsViewModel()

    var body: some View {
        NavigationStack {
            ZStack {
                CelestialScreenBackdrop()

                ScrollView {
                    VStack(spacing: 16) {
                        Text("Settings")
                            .font(.largeTitle.weight(.bold))
                            .celestialScreenTitle()
                            .frame(maxWidth: .infinity, alignment: .leading)

                        VStack(spacing: 0) {
                            settingsRow(
                                title: "Rate us",
                                icon: "star.fill",
                                showChevron: false
                            ) {
                                settingsViewModel.rateApp()
                            }

                            Divider()
                                .background(Color.celestialStar.opacity(0.15))
                                .padding(.leading, 52)

                            settingsRow(
                                title: "Privacy",
                                icon: "hand.raised.fill",
                                showChevron: true
                            ) {
                                settingsViewModel.openPolicy(.privacyPolicy)
                            }

                            Divider()
                                .background(Color.celestialStar.opacity(0.15))
                                .padding(.leading, 52)

                            settingsRow(
                                title: "Terms",
                                icon: "doc.text.fill",
                                showChevron: true
                            ) {
                                settingsViewModel.openPolicy(.termsOfUse)
                            }
                        }
                        .padding(.vertical, 4)
                        .celestialCard(cornerRadius: 16, elevation: .medium)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .preferredColorScheme(.dark)
        }
    }

    private func settingsRow(
        title: String,
        icon: String,
        showChevron: Bool,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Image(systemName: icon)
                    .font(.body.weight(.semibold))
                    .foregroundStyle(Color.celestialStar)
                    .frame(width: 28, alignment: .center)

                Text(title)
                    .font(.body.weight(.medium))
                    .foregroundStyle(.primary)

                Spacer(minLength: 8)

                if showChevron {
                    Image(systemName: "chevron.right")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.celestialStar.opacity(0.55))
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    SettingsView()
}
