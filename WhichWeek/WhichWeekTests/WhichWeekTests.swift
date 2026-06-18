//
//  WhichWeekTests.swift
//  WhichWeekTests
//
//  Created by Arthur Nsereko Kahwa on 2026-03-31.
//

import Testing
@testable import WhichWeek
import Foundation

/// Helper to create a `Date` from year/month/day using the ISO 8601 calendar.
private func makeDate(year: Int, month: Int, day: Int) -> Date {
    var components = DateComponents()
    components.year = year
    components.month = month
    components.day = day
    let calendar = Calendar(identifier: .iso8601)
    return calendar.date(from: components)!
}

// MARK: - Initialization

@Suite("Initialization")
@MainActor
struct InitializationTests {
    @Test("Init sets selectedWeek to current ISO week")
    func initSetsCurrentWeek() {
        let dm = DateManager()
        let calendar = Calendar(identifier: .iso8601)
        let expectedWeek = calendar.component(.weekOfYear, from: Date())
        #expect(dm.selectedWeek == expectedWeek)
    }

    @Test("Init sets selectedYear to current ISO year")
    func initSetsCurrentYear() {
        let dm = DateManager()
        let calendar = Calendar(identifier: .iso8601)
        let expectedYear = calendar.component(.yearForWeekOfYear, from: Date())
        #expect(dm.selectedYear == expectedYear)
    }
}

// MARK: - weeksInYear

@Suite("weeksInYear")
@MainActor
struct WeeksInYearTests {
    @Test("2026 has 53 weeks")
    func year2026Has53Weeks() {
        let dm = DateManager()
        dm.selectedYear = 2026
        #expect(dm.weeksInYear == 53)
    }

    @Test("2025 has 52 weeks")
    func year2025Has52Weeks() {
        let dm = DateManager()
        dm.selectedYear = 2025
        #expect(dm.weeksInYear == 52)
    }

    @Test("2024 has 52 weeks")
    func year2024Has52Weeks() {
        let dm = DateManager()
        dm.selectedYear = 2024
        #expect(dm.weeksInYear == 52)
    }

    @Test("2020 has 53 weeks")
    func year2020Has53Weeks() {
        let dm = DateManager()
        dm.selectedYear = 2020
        #expect(dm.weeksInYear == 53)
    }

    @Test("2000 has 52 weeks")
    func year2000Has52Weeks() {
        let dm = DateManager()
        dm.selectedYear = 2000
        #expect(dm.weeksInYear == 52)
    }

    @Test("1970 has 53 weeks")
    func year1970Has53Weeks() {
        let dm = DateManager()
        dm.selectedYear = 1970
        #expect(dm.weeksInYear == 53)
    }
}

// MARK: - yearRange

@Suite("yearRange")
@MainActor
struct YearRangeTests {
    @Test("Starts at 1970")
    func startsAt1970() {
        let dm = DateManager()
        #expect(dm.yearRange.lowerBound == 1970)
    }

    @Test("Ends at 2100")
    func endsAt2100() {
        let dm = DateManager()
        #expect(dm.yearRange.upperBound == 2100)
    }
}

// MARK: - weekNumberText

@Suite("weekNumberText")
@MainActor
struct WeekNumberTextTests {
    @Test("Returns string of selectedWeek")
    func returnsStringOfSelectedWeek() {
        let dm = DateManager()
        dm.selectedWeek = 42
        #expect(dm.weekNumberText == "42")
    }

    @Test("Returns '1' for week 1")
    func returnsOneForWeek1() {
        let dm = DateManager()
        dm.selectedWeek = 1
        #expect(dm.weekNumberText == "1")
    }

    @Test("Returns '53' for week 53")
    func returns53ForWeek53() {
        let dm = DateManager()
        dm.selectedWeek = 53
        #expect(dm.weekNumberText == "53")
    }
}

// MARK: - isLeapYear

@Suite("isLeapYear")
@MainActor
struct IsLeapYearTests {
    @Test("2024 is a leap year")
    func year2024IsLeap() {
        let dm = DateManager()
        dm.selectedYear = 2024
        #expect(dm.isLeapYear == true)
    }

    @Test("2025 is not a leap year")
    func year2025IsNotLeap() {
        let dm = DateManager()
        dm.selectedYear = 2025
        #expect(dm.isLeapYear == false)
    }

    @Test("2000 is a leap year (divisible by 400)")
    func year2000IsLeap() {
        let dm = DateManager()
        dm.selectedYear = 2000
        #expect(dm.isLeapYear == true)
    }

    @Test("1900 is not a leap year (divisible by 100 but not 400)")
    func year1900IsNotLeap() {
        let dm = DateManager()
        dm.selectedYear = 1900
        #expect(dm.isLeapYear == false)
    }

    @Test("2100 is not a leap year (divisible by 100 but not 400)")
    func year2100IsNotLeap() {
        let dm = DateManager()
        dm.selectedYear = 2100
        #expect(dm.isLeapYear == false)
    }

    @Test("2400 is a leap year (divisible by 400)")
    func year2400IsLeap() {
        let dm = DateManager()
        // Set selectedDate directly — selectedYear setter clamps to yearRange (1970...2100)
        dm.selectedDate = Calendar(identifier: .iso8601)
            .date(from: DateComponents(weekday: 2, weekOfYear: 1, yearForWeekOfYear: 2400))!
        #expect(dm.isLeapYear == true)
    }
}

// MARK: - mondayOfSelectedWeek

@Suite("mondayOfSelectedWeek")
@MainActor
struct MondayOfSelectedWeekTests {
    private let calendar = Calendar(identifier: .iso8601)

    @Test("Week 1, 2026: is a Monday")
    func week1Year2026IsMonday() {
        let dm = DateManager()
        dm.selectedYear = 2026
        dm.selectedWeek = 1
        let weekday = calendar.component(.weekday, from: dm.mondayOfSelectedWeek)
        #expect(weekday == 2)
    }

    @Test("Week 1, 2026: correct date is Dec 29, 2025")
    func week1Year2026CorrectDate() {
        let dm = DateManager()
        dm.selectedYear = 2026
        dm.selectedWeek = 1
        let components = calendar.dateComponents([.year, .month, .day], from: dm.mondayOfSelectedWeek)
        #expect(components.year == 2025)
        #expect(components.month == 12)
        #expect(components.day == 29)
    }

    @Test("Week 53, 2026: is a Monday")
    func week53Year2026IsMonday() {
        let dm = DateManager()
        dm.selectedYear = 2026
        dm.selectedWeek = 53
        let weekday = calendar.component(.weekday, from: dm.mondayOfSelectedWeek)
        #expect(weekday == 2)
    }

    @Test("Week 14, 2026: weekday is Monday (weekday == 2)")
    func week14Year2026IsMonday() {
        let dm = DateManager()
        dm.selectedYear = 2026
        dm.selectedWeek = 14
        let weekday = calendar.component(.weekday, from: dm.mondayOfSelectedWeek)
        #expect(weekday == 2)
    }
}

// MARK: - weekDateRange

@Suite("weekDateRange")
@MainActor
struct WeekDateRangeTests {
    private let calendar = Calendar(identifier: .iso8601)

    @Test("Range spans exactly 6 days (Monday to Sunday)")
    func rangeSpans6Days() {
        let dm = DateManager()
        dm.selectedYear = 2026
        dm.selectedWeek = 14
        let range = dm.weekDateRange
        let days = calendar.dateComponents([.day], from: range.lowerBound, to: range.upperBound).day!
        #expect(days == 6)
    }

    @Test("Lower bound is a Monday")
    func lowerBoundIsMonday() {
        let dm = DateManager()
        dm.selectedYear = 2026
        dm.selectedWeek = 14
        let weekday = calendar.component(.weekday, from: dm.weekDateRange.lowerBound)
        #expect(weekday == 2)
    }

    @Test("Upper bound is a Sunday")
    func upperBoundIsSunday() {
        let dm = DateManager()
        dm.selectedYear = 2026
        dm.selectedWeek = 14
        let weekday = calendar.component(.weekday, from: dm.weekDateRange.upperBound)
        #expect(weekday == 1)
    }

    @Test("Week 1, 2026 range starts Dec 29, 2025")
    func week1Year2026StartsCorrectly() {
        let dm = DateManager()
        dm.selectedYear = 2026
        dm.selectedWeek = 1
        let components = calendar.dateComponents([.year, .month, .day], from: dm.weekDateRange.lowerBound)
        #expect(components.year == 2025)
        #expect(components.month == 12)
        #expect(components.day == 29)
    }
}

// MARK: - weekDates

@Suite("weekDates")
@MainActor
struct WeekDatesTests {
    private let calendar = Calendar(identifier: .iso8601)

    @Test("Always returns exactly 7 DateComponents")
    func returnsExactly7() {
        let dm = DateManager()
        dm.selectedYear = 2026
        dm.selectedWeek = 14
        #expect(dm.weekDates.count == 7)
    }

    @Test("All 7 dates are consecutive days")
    func allDatesAreConsecutive() {
        let dm = DateManager()
        dm.selectedYear = 2026
        dm.selectedWeek = 14
        let dates = dm.weekDates
            .compactMap { calendar.date(from: $0) }
            .sorted()
        #expect(dates.count == 7)
        for i in 1..<dates.count {
            let daysBetween = calendar.dateComponents([.day], from: dates[i - 1], to: dates[i]).day!
            #expect(daysBetween == 1)
        }
    }

    @Test("Week 1, 2026 spans Dec 29 2025 - Jan 4 2026 (cross-year boundary)")
    func week1Year2026CrossesYearBoundary() {
        let dm = DateManager()
        dm.selectedYear = 2026
        dm.selectedWeek = 1
        let dates = dm.weekDates
            .compactMap { calendar.date(from: $0) }
            .sorted()
        #expect(dates.count == 7)

        let firstComponents = calendar.dateComponents([.year, .month, .day], from: dates.first!)
        #expect(firstComponents.year == 2025)
        #expect(firstComponents.month == 12)
        #expect(firstComponents.day == 29)

        let lastComponents = calendar.dateComponents([.year, .month, .day], from: dates.last!)
        #expect(lastComponents.year == 2026)
        #expect(lastComponents.month == 1)
        #expect(lastComponents.day == 4)
    }
}

// MARK: - updateFromDate

@Suite("updateFromDate")
@MainActor
struct UpdateFromDateTests {
    @Test("Passing Jan 1, 2026 sets week 1 and year 2026")
    func jan1_2026() {
        let dm = DateManager()
        dm.updateFromDate(makeDate(year: 2026, month: 1, day: 1))
        #expect(dm.selectedWeek == 1)
        #expect(dm.selectedYear == 2026)
    }

    @Test("Passing Dec 31, 2025 sets week 1 and year 2026 (ISO year boundary)")
    func dec31_2025_isoYearBoundary() {
        let dm = DateManager()
        dm.updateFromDate(makeDate(year: 2025, month: 12, day: 31))
        #expect(dm.selectedWeek == 1)
        #expect(dm.selectedYear == 2026)
    }

    @Test("Passing June 15, 2025 sets week 24 and year 2025")
    func june15_2025() {
        let dm = DateManager()
        dm.updateFromDate(makeDate(year: 2025, month: 6, day: 15))
        #expect(dm.selectedWeek == 24)
        #expect(dm.selectedYear == 2025)
    }
}

// MARK: - resetToCurrentWeek

@Suite("resetToCurrentWeek")
@MainActor
struct ResetToCurrentWeekTests {
    @Test("After modifying selectedWeek/Year, reset restores current values")
    func resetRestoresCurrentValues() {
        let dm = DateManager()
        let calendar = Calendar(identifier: .iso8601)
        let expectedWeek = calendar.component(.weekOfYear, from: Date())
        let expectedYear = calendar.component(.yearForWeekOfYear, from: Date())

        // Modify to something different
        dm.selectedWeek = 1
        dm.selectedYear = 1970

        dm.resetToCurrentWeek()

        #expect(dm.selectedWeek == expectedWeek)
        #expect(dm.selectedYear == expectedYear)
    }
}

// MARK: - Edge Cases (Week Clamping)

@Suite("Edge cases - week clamping")
@MainActor
struct EdgeCaseTests {
    @Test("Setting selectedYear from 53-week year to 52-week year: weeksInYear changes")
    func weeksInYearChangesWithYear() {
        let dm = DateManager()
        dm.selectedYear = 2026 // 53-week year
        #expect(dm.weeksInYear == 53)

        dm.selectedYear = 2025 // 52-week year
        #expect(dm.weeksInYear == 52)
    }

    @Test("Week 53 in a 52-week year: weeksInYear returns 52")
    func week53In52WeekYear() {
        let dm = DateManager()
        dm.selectedYear = 2025
        dm.selectedWeek = 53
        #expect(dm.weeksInYear == 52)
    }
}

// MARK: - DaysView day count logic

@Test func daysInRangeInclusiveSameDay() {
    let date = Date.now
    #expect(daysInRange(from: date, to: date) == 1)
}

@Test func daysInRangeOneWeek() {
    let cal = Calendar(identifier: .iso8601)
    let monday = cal.date(from: DateComponents(weekday: 2, weekOfYear: 14, yearForWeekOfYear: 2026))!
    let sunday = cal.date(byAdding: .day, value: 6, to: monday)!
    #expect(daysInRange(from: monday, to: sunday) == 7)
}

@Test func daysInRangeMultipleWeeks() {
    let cal = Calendar.current
    let start = cal.date(from: DateComponents(year: 2026, month: 3, day: 30))!
    let end   = cal.date(from: DateComponents(year: 2026, month: 4, day: 15))!
    #expect(daysInRange(from: start, to: end) == 17)
}

// MARK: - Week Rollover Timer Helpers

@Suite("Week rollover timer helpers")
@MainActor
struct WeekRolloverTimerTests {
    let cal = Calendar.current
    let dm  = DateManager()

    @Test("nextMondayMidnight returns a Monday")
    func nextMondayMidnightIsMonday() {
        let thursday = makeDate(year: 2026, month: 4, day: 3)
        let next     = dm.nextMondayMidnight(after: thursday)
        #expect(cal.component(.weekday, from: next) == 2)
    }

    @Test("nextMondayMidnight from Thursday Apr 3 is Monday Apr 6")
    func nextMondayMidnightCorrectDate() {
        let thursday = makeDate(year: 2026, month: 4, day: 3)
        let next     = dm.nextMondayMidnight(after: thursday)
        let c        = cal.dateComponents([.year, .month, .day], from: next)
        #expect(c.year  == 2026)
        #expect(c.month == 4)
        #expect(c.day   == 6)
    }

    @Test("nextMondayMidnight from Monday Apr 6 is Monday Apr 13 (not same day)")
    func nextMondayMidnightFromMondayIsNextWeek() {
        let monday = makeDate(year: 2026, month: 4, day: 6)
        let next   = dm.nextMondayMidnight(after: monday)
        let c      = cal.dateComponents([.year, .month, .day], from: next)
        #expect(c.day == 13)
    }

    @Test("nextMondayMidnight time components are all zero")
    func nextMondayMidnightIsMidnight() {
        let thursday = makeDate(year: 2026, month: 4, day: 3)
        let next     = dm.nextMondayMidnight(after: thursday)
        let c        = cal.dateComponents([.hour, .minute, .second], from: next)
        #expect(c.hour   == 0)
        #expect(c.minute == 0)
        #expect(c.second == 0)
    }
}
