//
//  DateFormatting.swift
//  162CelestialLog
//

import Foundation

private let mediumDateTimeFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateFormat = "d MMM yyyy, HH:mm"
    formatter.locale = Locale(identifier: "en_US_POSIX")
    return formatter
}()

private let shortDateFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateFormat = "MM/dd/yyyy"
    formatter.locale = Locale(identifier: "en_US_POSIX")
    return formatter
}()

func formattedDate(_ date: Date) -> String {
    mediumDateTimeFormatter.string(from: date)
}

func formattedShortDate(_ date: Date) -> String {
    shortDateFormatter.string(from: date)
}

private let timeOnlyFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateFormat = "HH:mm"
    formatter.locale = Locale(identifier: "en_US_POSIX")
    return formatter
}()

func formattedTime(_ date: Date) -> String {
    timeOnlyFormatter.string(from: date)
}
