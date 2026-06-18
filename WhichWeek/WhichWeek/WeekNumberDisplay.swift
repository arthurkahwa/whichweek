//
//  WeekNumberDisplay.swift
//  WhichWeek
//
//  Created by Arthur Nsereko Kahwa on 2026-04-02.
//

import SwiftUI

struct WeekNumberDisplay: View {
    let weekNumber: String
    let weekStart: Date
    let weekEnd: Date
    let isLeapYear: Bool

    @Environment(\.colorScheme) private var colorScheme
    @ScaledMetric(relativeTo: .largeTitle) private var weekNumberSize: CGFloat = 0

    init(
        weekNumber: String,
        weekStart: Date,
        weekEnd: Date,
        isLeapYear: Bool,
        baseSize: CGFloat = 96
    ) {
        self.weekNumber = weekNumber
        self.weekStart = weekStart
        self.weekEnd = weekEnd
        self.isLeapYear = isLeapYear
        _weekNumberSize = ScaledMetric(wrappedValue: baseSize, relativeTo: .largeTitle)
    }

    private var theme: AppTheme { AppTheme(colorScheme) }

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

    private var dateRangeText: String {
        "\(Self.startFormatter.string(from: weekStart)) – \(Self.endFormatter.string(from: weekEnd))"
    }

    private static let accessibilityFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateStyle = .long
        f.timeStyle = .none
        return f
    }()

    private var accessibilityDateRange: String {
        "\(Self.accessibilityFormatter.string(from: weekStart)) to \(Self.accessibilityFormatter.string(from: weekEnd))"
    }

    var body: some View {
        ZStack {
            if theme.isDark {
                RoundedRectangle(cornerRadius: 24)
                    .fill(LinearGradient.accent)
                    .shadow(color: .accentStart.opacity(0.45), radius: 32, y: 8)
            } else {
                RoundedRectangle(cornerRadius: 24)
                    .fill(theme.heroCardLightBackground)
                    .shadow(color: .accentStart.opacity(0.10), radius: 20, y: 4)
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .strokeBorder(Color.accentStart.opacity(0.15))
                    )
            }

            VStack(spacing: 6) {
                Text("ISO Week")
                    .font(.caption2)
                    .textCase(.uppercase)
                    .tracking(2.5)
                    .foregroundStyle(theme.heroLabelText)

                if theme.isDark {
                    Text(weekNumber)
                        .font(.system(size: weekNumberSize, weight: .black, design: .monospaced))
                        .minimumScaleFactor(0.3)
                        .foregroundStyle(.white)
                } else {
                    Text(weekNumber)
                        .font(.system(size: weekNumberSize, weight: .black, design: .monospaced))
                        .minimumScaleFactor(0.3)
                        .foregroundStyle(LinearGradient.accent)
                }

                Text(dateRangeText)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundStyle(theme.heroDateRangeText)

                if isLeapYear {
                    Text("Leap Year")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .textCase(.uppercase)
                        .tracking(1)
                        .foregroundStyle(theme.leapBadgeText)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 5)
                        .background(theme.leapBadgeBackground)
                        .overlay(
                            Capsule().strokeBorder(theme.leapBadgeBorder)
                        )
                        .clipShape(.capsule)
                }
            }
            .padding(.vertical, 28)
            .padding(.horizontal, 20)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityAddTraits(.isHeader)
        .accessibilityLabel({
            let leapSuffix = isLeapYear ? ", \(String(localized: "Leap Year"))" : ""
            return "\(String(localized: "ISO Week")) \(weekNumber), \(accessibilityDateRange)\(leapSuffix)"
        }())
    }
}

#Preview {
    let cal = Calendar(identifier: .iso8601)
    let monday = cal.date(from: DateComponents(weekday: 2, weekOfYear: 14, yearForWeekOfYear: 2026))!
    let sunday = cal.date(byAdding: .day, value: 6, to: monday)!

    VStack(spacing: 20) {
        WeekNumberDisplay(weekNumber: "14", weekStart: monday, weekEnd: sunday, isLeapYear: true)
        WeekNumberDisplay(weekNumber: "14", weekStart: monday, weekEnd: sunday, isLeapYear: false, baseSize: 64)
    }
    .padding()
    .appBackground()
}
