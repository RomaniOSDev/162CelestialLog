//
//  ContentView.swift
//  162CelestialLog
//

import SwiftUI
import UserNotifications

struct ContentView: View {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    @StateObject private var viewModel = CelestialLogViewModel()

    var body: some View {
        Group {
            if hasCompletedOnboarding {
                MainTabView(viewModel: viewModel)
            } else {
                OnboardingView()
            }
        }
    }
}

// MARK: - Main tabs (after onboarding)

private struct MainTabView: View {
    @ObservedObject var viewModel: CelestialLogViewModel
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView(viewModel: viewModel, selectedTab: $selectedTab)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)

            ConstellationsView(viewModel: viewModel)
                .tabItem {
                    Label("Constellations", systemImage: "star.circle.fill")
                }
                .tag(1)

            StarsView(viewModel: viewModel)
                .tabItem {
                    Label("Stars", systemImage: "star.fill")
                }
                .tag(2)

            ObservationsView(viewModel: viewModel)
                .tabItem {
                    Label("Observations", systemImage: "binoculars.fill")
                }
                .tag(3)

            EventsView(viewModel: viewModel)
                .tabItem {
                    Label("Events", systemImage: "calendar")
                }
                .tag(4)

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(5)
        }
        .tint(.celestialStar)
        .onAppear {
            viewModel.loadFromUserDefaults()
            UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { _, _ in }
        }
    }
}

#Preview("App") {
    ContentView()
}
