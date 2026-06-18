//
//  WatchComplicationDataSource.swift
//  WhichWeekWatchComplications
//

import Foundation

// MARK: - Timeline entry

struct WatchComplicationEntry {
    let date: Date        // Monday 00:00 of the displayed week
    let weekNumber: String
    let dateRange: String
    let isLeapYear: Bool
}

// MARK: - Data source (internal for testability)

/// Pure date-arithmetic helper. Internal (not private) so this file can be
/// added to WhichWeekWatchTests via target membership without needing to
/// import the WidgetKit extension bundle.
struct WatchComplicationDataSource {
    private let calendar = Calendar(identifier: .iso8601)

    private static let startFormatter: DateFormatter = {
        let f = DateFormatter()
        f.setLocalizedDateFormatFromTemplate("MMMd")
        return f
    }()

    private static let endFormatter: DateFormatter = {
        let f = DateFormatter()
        f.setLocalizedDateFormatFromTemplate("MMMdyyyy")
        return f
    }()

    /// Returns the Monday at 00:00 of the ISO week that contains `date`.
    func mondayOfWeek(containing date: Date) -> Date {
        var components = calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: date)
        components.weekday = 2 // Monday
        return calendar.date(from: components)!
    }

    /// Builds a timeline entry for the ISO week containing `date`.
    func makeEntry(for date: Date) -> WatchComplicationEntry {
        let monday = mondayOfWeek(containing: date)
        let sunday = calendar.date(byAdding: .day, value: 6, to: monday)!
        let weekNumber = "\(calendar.component(.weekOfYear, from: monday))"
        let year = calendar.component(.yearForWeekOfYear, from: monday)
        let isLeap = year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
        let range = "\(Self.startFormatter.string(from: monday)) – \(Self.endFormatter.string(from: sunday))"
        return WatchComplicationEntry(date: monday, weekNumber: weekNumber, dateRange: range, isLeapYear: isLeap)
    }

    /// Returns `count` weekly entries starting from the ISO week containing `start`.
    func entries(from start: Date, count: Int) -> [WatchComplicationEntry] {
        var result: [WatchComplicationEntry] = []
        var weekStart = mondayOfWeek(containing: start)
        for _ in 0..<count {
            result.append(makeEntry(for: weekStart))
            weekStart = calendar.date(byAdding: .day, value: 7, to: weekStart)!
        }
        return result
    }
}
