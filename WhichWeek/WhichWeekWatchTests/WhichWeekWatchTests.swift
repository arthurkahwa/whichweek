//
//  WhichWeekWatchTests.swift
//  WhichWeekWatchTests
//

import Testing
import Foundation

private func makeDate(year: Int, month: Int, day: Int) -> Date {
    var components = DateComponents()
    components.year = year
    components.month = month
    components.day = day
    return Calendar(identifier: .iso8601).date(from: components)!
}

@Suite("WatchComplicationDataSource")
struct WatchComplicationDataSourceTests {
    let ds = WatchComplicationDataSource()
    let cal = Calendar(identifier: .iso8601)

    // Apr 3, 2026 (Thursday) — ISO week 14 of 2026
    let thursday: Date = makeDate(year: 2026, month: 4, day: 3)

    @Test("mondayOfWeek returns a Monday")
    func mondayOfWeekReturnsMonday() {
        let monday = ds.mondayOfWeek(containing: thursday)
        #expect(cal.component(.weekday, from: monday) == 2)
    }

    @Test("mondayOfWeek for Thursday Apr 3 is Mar 30")
    func mondayOfWeekCorrectDate() {
        let monday = ds.mondayOfWeek(containing: thursday)
        let c = cal.dateComponents([.year, .month, .day], from: monday)
        #expect(c.year == 2026)
        #expect(c.month == 3)
        #expect(c.day == 30)
    }

    @Test("weekNumber for Apr 3, 2026 is 14")
    func weekNumberForKnownDate() {
        let entry = ds.makeEntry(for: thursday)
        #expect(entry.weekNumber == "14")
    }

    @Test("2024 is a leap year")
    func leapYearDetection() {
        let entry = ds.makeEntry(for: makeDate(year: 2024, month: 3, day: 15))
        #expect(entry.isLeapYear == true)
    }

    @Test("2026 is not a leap year")
    func nonLeapYearDetection() {
        let entry = ds.makeEntry(for: thursday)
        #expect(entry.isLeapYear == false)
    }

    @Test("2000 is a leap year (divisible by 400)")
    func leapYear2000() {
        let entry = ds.makeEntry(for: makeDate(year: 2000, month: 6, day: 1))
        #expect(entry.isLeapYear == true)
    }

    @Test("1900 is not a leap year (divisible by 100 but not 400)")
    func nonLeapYear1900() {
        let entry = ds.makeEntry(for: makeDate(year: 1900, month: 6, day: 1))
        #expect(entry.isLeapYear == false)
    }

    @Test("Dec 28, 2020 is in week 53 (53-week year)")
    func week53Year() {
        let entry = ds.makeEntry(for: makeDate(year: 2020, month: 12, day: 28))
        #expect(entry.weekNumber == "53")
    }

    @Test("Dec 29, 2025 (Monday) is in ISO week 1 of 2026")
    func isoYearBoundary() {
        let entry = ds.makeEntry(for: makeDate(year: 2025, month: 12, day: 29))
        #expect(entry.weekNumber == "1")
    }

    @Test("entries(from:count:8) returns 8 entries")
    func entriesCount() {
        let entries = ds.entries(from: thursday, count: 8)
        #expect(entries.count == 8)
    }

    @Test("consecutive entries are exactly 7 days apart")
    func entriesAreOneWeekApart() {
        let entries = ds.entries(from: thursday, count: 3)
        let diff = cal.dateComponents([.day], from: entries[0].date, to: entries[1].date).day!
        #expect(diff == 7)
    }

    @Test("entry date is the Monday of its week")
    func entryDateIsMonday() {
        let entry = ds.makeEntry(for: thursday)
        #expect(cal.component(.weekday, from: entry.date) == 2)
    }
}
