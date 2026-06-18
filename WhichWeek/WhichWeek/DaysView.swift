//
//  DaysView.swift
//  WhichWeek
//
//  Created by Arthur Nsereko Kahwa on 2026-04-03.
//

import SwiftUI

/// Returns the number of calendar days from `start` to `end`, inclusive.
/// Returns 1 when start == end.
func daysInRange(from start: Date, to end: Date) -> Int {
    let components = Calendar.current.dateComponents([.day], from: start, to: end)
    return max(1, (components.day ?? 0) + 1)
}

struct DaysView: View {
    @State private var startDate = DaysView.currentWeekMonday()
    @State private var endDate   = DaysView.currentWeekSunday()

    @Environment(\.colorScheme) private var colorScheme
    private var theme: AppTheme { AppTheme(colorScheme) }

    var body: some View {
        // Compute once per body evaluation so daysInRange (Calendar call) runs exactly once.
        let days = daysInRange(from: startDate, to: endDate)
        let weeks = days / 7
        let remainingDays = days % 7
        let theme = self.theme

        return ScrollView {
            VStack(spacing: 12) {
                Text("Days in Range")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .textCase(.uppercase)
                    .tracking(2)
                    .foregroundStyle(theme.secondaryText)
                    .accessibilityAddTraits(.isHeader)

                // Hero count card
                VStack(spacing: 4) {
                    if colorScheme == .dark {
                        Text("\(days)")
                            .font(.system(size: 80, weight: .black, design: .monospaced))
                            .minimumScaleFactor(0.4)
                            .foregroundStyle(.white)
                    } else {
                        Text("\(days)")
                            .font(.system(size: 80, weight: .black, design: .monospaced))
                            .minimumScaleFactor(0.4)
                            .foregroundStyle(LinearGradient.accent)
                    }

                    Text(days == 1 ? "day selected" : "days selected")
                        .font(.subheadline)
                        .foregroundStyle(theme.secondaryText)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 28)
                .background(theme.surface)
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .strokeBorder(theme.surfaceBorder)
                )
                .clipShape(.rect(cornerRadius: 24))
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("\(days) \(days == 1 ? String(localized: "day selected") : String(localized: "days selected"))")

                // From / To date pickers
                VStack(spacing: 0) {
                    DatePicker("From", selection: $startDate, displayedComponents: .date)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .foregroundStyle(theme.primaryText)

                    Divider()
                        .padding(.horizontal, 16)
                        .accessibilityHidden(true)

                    DatePicker("To", selection: $endDate, in: startDate..., displayedComponents: .date)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .foregroundStyle(theme.primaryText)
                }
                .background(theme.surface)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(theme.surfaceBorder)
                )
                .clipShape(.rect(cornerRadius: 16))

                // Breakdown card
                HStack(spacing: 0) {
                    BreakdownCell(value: weeks, label: "Weeks")

                    Divider()
                        .frame(maxHeight: 48)
                        .accessibilityHidden(true)

                    BreakdownCell(value: remainingDays, label: "Days")
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(theme.surface)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(theme.surfaceBorder)
                )
                .clipShape(.rect(cornerRadius: 16))
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
            .padding(.bottom, AppTheme.pillClearance)
        }
        .scrollBounceBehavior(.basedOnSize)
    }

    // MARK: - Default dates

    private static let isoCalendar = Calendar(identifier: .iso8601)

    private static func currentWeekMonday() -> Date {
        let now = Date.now
        var dc = DateComponents()
        dc.yearForWeekOfYear = isoCalendar.component(.yearForWeekOfYear, from: now)
        dc.weekOfYear        = isoCalendar.component(.weekOfYear, from: now)
        dc.weekday           = 2
        return isoCalendar.date(from: dc) ?? now
    }

    private static func currentWeekSunday() -> Date {
        let monday = currentWeekMonday()
        return isoCalendar.date(byAdding: .day, value: 6, to: monday) ?? monday
    }
}

// MARK: - BreakdownCell

private struct BreakdownCell: View {
    let value: Int
    let label: String

    @Environment(\.colorScheme) private var colorScheme
    private var theme: AppTheme { AppTheme(colorScheme) }

    var body: some View {
        VStack(spacing: 2) {
            Text("\(value)")
                .font(.system(.title2, design: .monospaced, weight: .bold))
                .foregroundStyle(theme.primaryText)
            Text(label)
                .font(.caption2)
                .textCase(.uppercase)
                .tracking(1)
                .foregroundStyle(theme.secondaryText)
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(value) \(label)")
    }
}

#Preview {
    DaysView()
        .appBackground()
}
