//
//  EventsView.swift
//  162CelestialLog
//

import SwiftUI

struct EventsView: View {
    @ObservedObject var viewModel: CelestialLogViewModel
    @State private var showAdd = false
    @State private var eventToEdit: AstronomicalEvent?

    private var sortedEvents: [AstronomicalEvent] {
        viewModel.events.sorted { $0.date < $1.date }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                CelestialScreenBackdrop()

                VStack(spacing: 0) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Astronomical events")
                            .font(.largeTitle.weight(.bold))
                            .celestialScreenTitle()
                        Text("\(sortedEvents.count) saved")
                            .font(.caption.weight(.semibold))
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 10)

                    if sortedEvents.isEmpty {
                        CelestialEmptyState(
                            systemImage: "calendar.badge.clock",
                            title: "No events yet",
                            message: "Add showers, oppositions, or eclipses. Swipe to delete or toggle reminders."
                        )
                        .padding(16)
                        Spacer(minLength: 0)
                    } else {
                        List {
                            ForEach(sortedEvents) { event in
                                Button {
                                    eventToEdit = event
                                } label: {
                                    EventCard(event: event)
                                }
                                .buttonStyle(.plain)
                                .listRowInsets(EdgeInsets(top: 7, leading: 16, bottom: 7, trailing: 16))
                                .listRowBackground(Color.clear)
                                .listRowSeparator(.hidden)
                                .swipeActions {
                                    Button(role: .destructive) {
                                        viewModel.deleteEvent(event)
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }

                                    Button {
                                        viewModel.toggleNotification(event)
                                    } label: {
                                        Label(event.isNotified ? "Mute" : "Remind", systemImage: "bell")
                                    }
                                    .tint(.celestialStar)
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
                    .accessibilityLabel("Add event")
                }
            }
            .sheet(isPresented: $showAdd) {
                NavigationStack {
                    AddEventView(viewModel: viewModel, editing: nil)
                }
            }
            .sheet(item: $eventToEdit) { event in
                NavigationStack {
                    AddEventView(viewModel: viewModel, editing: event)
                }
            }
        }
    }
}
