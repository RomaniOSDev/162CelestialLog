//
//  OnboardingView.swift
//  162CelestialLog
//

import SwiftUI

struct OnboardingView: View {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    @State private var page = 0

    var body: some View {
        ZStack {
            CelestialScreenBackdrop()

            VStack(spacing: 0) {
                TabView(selection: $page) {
                    OnboardingPageView(
                        systemImage: "star.circle.fill",
                        title: "Build your sky catalog",
                        message: "Add constellations, attach stars, and keep favorites at your fingertips — all offline, on your device."
                    )
                    .tag(0)

                    OnboardingPageView(
                        systemImage: "binoculars.fill",
                        title: "Log every session",
                        message: "Record targets, location, gear, sky quality, and notes so your memory stays as sharp as your optics."
                    )
                    .tag(1)

                    OnboardingPageView(
                        systemImage: "calendar.badge.clock",
                        title: "Plan ahead",
                        message: "Track upcoming phenomena and toggle reminders when you want a nudge before the night of the event."
                    )
                    .tag(2)
                }
                .tabViewStyle(.page(indexDisplayMode: .always))
                .indexViewStyle(.page(backgroundDisplayMode: .always))

                HStack(spacing: 16) {
                    Button("Skip") {
                        finishOnboarding()
                    }
                    .font(.subheadline.weight(.semibold))
                    .foregroundColor(.gray)

                    Spacer()

                    if page < 2 {
                        Button {
                            withAnimation(.easeInOut(duration: 0.25)) {
                                page += 1
                            }
                        } label: {
                            Text("Next")
                                .font(.headline.weight(.semibold))
                                .foregroundColor(.celestialBackground)
                                .padding(.horizontal, 28)
                                .padding(.vertical, 14)
                                .background(
                                    Capsule()
                                        .fill(Color.celestialStar)
                                )
                        }
                        .buttonStyle(.plain)
                    } else {
                        Button {
                            finishOnboarding()
                        } label: {
                            Text("Get started")
                                .font(.headline.weight(.semibold))
                                .foregroundColor(.celestialBackground)
                                .padding(.horizontal, 24)
                                .padding(.vertical, 14)
                                .background(
                                    Capsule()
                                        .fill(Color.celestialStar)
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 20)
                .padding(.bottom, 8)
            }
        }
        .preferredColorScheme(.dark)
    }

    private func finishOnboarding() {
        hasCompletedOnboarding = true
    }
}

// MARK: - Page

private struct OnboardingPageView: View {
    let systemImage: String
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: 28) {
            Spacer(minLength: 24)

            ZStack {
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [
                                Color.celestialStar.opacity(0.35),
                                Color.celestialStar.opacity(0.05),
                            ],
                            center: .center,
                            startRadius: 10,
                            endRadius: 120
                        )
                    )
                    .frame(width: 200, height: 200)
                    .overlay(
                        Circle()
                            .strokeBorder(
                                LinearGradient(
                                    colors: [
                                        Color.celestialStar.opacity(0.55),
                                        Color.celestialStar.opacity(0.1),
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1.5
                            )
                    )

                Image(systemName: systemImage)
                    .font(.system(size: 72, weight: .medium))
                    .foregroundStyle(Color.celestialStar, Color.white.opacity(0.35))
                    .symbolRenderingMode(.palette)
            }

            VStack(spacing: 14) {
                Text(title)
                    .font(.title.weight(.bold))
                    .multilineTextAlignment(.center)
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.white, Color.celestialStar.opacity(0.9)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .padding(.horizontal, 8)

                Text(message)
                    .font(.body)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .padding(.horizontal, 28)
            }

            Spacer(minLength: 32)
        }
    }
}

#Preview {
    OnboardingView()
}
