//
//  DateManager.swift
//  WhichWeek
//
//  Created by Arthur Nsereko Kahwa on 2026-04-01.
//

import Foundation

@Observable
@MainActor
final class DateManager {
    var selectedDate: Date = .now

    var selectedWeek: Int {
        get { calendar.component(.weekOfYear, from: selectedDate) }
        set { selectWeek(newValue) }
    }

    var selectedYear: Int {
        get { calendar.component(.yearForWeekOfYear, from: selectedDate) }
        set { selectYear(newValue) }
    }

    private let calendar = Calendar(identifier: .iso8601)

    init() {
        startWeekTimer()
    }

    var weeksInYear: Int {
        weeksIn(year: selectedYear)
    }

    func weeksIn(year: Int) -> Int {
        // Dec 28 always falls in the last ISO week of its year
        var components = DateComponents()
        components.year = year
        components.month = 12
        components.day = 28
        guard let date = calendar.date(from: components) else { return 52 }
        return calendar.component(.weekOfYear, from: date)
    }

    var yearRange: ClosedRange<Int> {
        1970...2100
    }

    var weekNumberText: String {
        "\(selectedWeek)"
    }

    var isLeapYear: Bool {
        selectedYear % 4 == 0 && (selectedYear % 100 != 0 || selectedYear % 400 == 0)
    }

    var mondayOfSelectedWeek: Date {
        var components = DateComponents()
        components.yearForWeekOfYear = selectedYear
        components.weekOfYear = selectedWeek
        components.weekday = 2 // Monday
        return calendar.date(from: components) ?? selectedDate
    }

    var weekDateRange: ClosedRange<Date> {
        let monday = mondayOfSelectedWeek
        let sunday = calendar.date(byAdding: .day, value: 6, to: monday) ?? monday
        return monday...sunday
    }

    func selectYear(_ year: Int) {
        let clampedYear = max(yearRange.lowerBound, min(year, yearRange.upperBound))
        var components = DateComponents()
        components.yearForWeekOfYear = clampedYear
        components.weekOfYear = min(selectedWeek, weeksIn(year: clampedYear))
        components.weekday = 2
        if let date = calendar.date(from: components) {
            selectedDate = date
        }
    }

    func selectWeek(_ week: Int) {
        let clamped = max(1, min(week, weeksIn(year: selectedYear)))
        var components = DateComponents()
        components.yearForWeekOfYear = selectedYear
        components.weekOfYear = clamped
        components.weekday = 2
        if let date = calendar.date(from: components) {
            selectedDate = date
        }
    }

    func updateFromDate(_ date: Date) {
        selectedDate = date
    }

    func resetToCurrentWeek() {
        selectedDate = .now
    }

    // MARK: - Week rollover timer

    // nonisolated(unsafe) lets deinit (which runs outside the main actor) cancel
    // the task. The compiler suggests plain `nonisolated` but that is not legal
    // on a mutable stored property in an @Observable class (Swift 6 limitation).
    // All non-deinit accesses happen on @MainActor, so this is safe.
    nonisolated(unsafe) private var weekRolloverTask: Task<Void, Never>?

    private func startWeekTimer() {
        weekRolloverTask?.cancel()
        weekRolloverTask = Task { [weak self] in
            while !Task.isCancelled {
                guard let self else { return }
                let fireDate = self.nextMondayMidnight(after: Date())
                let interval = max(0, fireDate.timeIntervalSinceNow)
                do {
                    try await Task.sleep(for: .seconds(interval))
                } catch {
                    return // cancelled
                }
                self.resetToCurrentWeek()
            }
        }
    }

    func nextMondayMidnight(after date: Date) -> Date {
        // Find next Monday strictly after `date`, at midnight local time.
        // weekday 2 = Monday in Gregorian/ISO calendar.
        var components = DateComponents()
        components.weekday = 2
        components.hour    = 0
        components.minute  = 0
        components.second  = 0
        // nextDate(after:matching:) is exclusive — returns next occurrence strictly after `date`
        return calendar.nextDate(
            after: date,
            matching: components,
            matchingPolicy: .nextTime
        ) ?? date.addingTimeInterval(7 * 24 * 3600)
    }

    deinit {
        weekRolloverTask?.cancel()
    }

    var weekDates: Set<DateComponents> {
        let monday = mondayOfSelectedWeek
        var dates = Set<DateComponents>()
        for offset in 0..<7 {
            guard let date = calendar.date(byAdding: .day, value: offset, to: monday) else { continue }
            dates.insert(calendar.dateComponents([.year, .month, .day], from: date))
        }
        return dates
    }
}
