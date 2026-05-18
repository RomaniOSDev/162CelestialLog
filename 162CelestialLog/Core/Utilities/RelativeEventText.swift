//
//  RelativeEventText.swift
//  162CelestialLog
//

import Foundation

func daysFromToday(to date: Date) -> Int {
    let calendar = Calendar.current
    let startToday = calendar.startOfDay(for: Date())
    let startTarget = calendar.startOfDay(for: date)
    return calendar.dateComponents([.day], from: startToday, to: startTarget).day ?? 0
}

/// Short English label for event proximity (e.g. "Today", "In 5 days", "3 days ago").
func eventProximityLabel(for date: Date) -> String {
    let d = daysFromToday(to: date)
    switch d {
    case ..<(-1): return "\(-d) days ago"
    case -1: return "Yesterday"
    case 0: return "Today"
    case 1: return "Tomorrow"
    default: return "In \(d) days"
    }
}
