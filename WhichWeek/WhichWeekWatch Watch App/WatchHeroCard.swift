//
//  WatchHeroCard.swift
//  WhichWeekWatch Watch App
//

import SwiftUI

struct WatchHeroCard: View {
    let weekNumber: String
    let weekStart: Date
    let weekEnd: Date
    let isLeapYear: Bool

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

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 16)
                .fill(WatchAppTheme.surface)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(WatchAppTheme.surfaceBorder)
                )

            VStack(spacing: 4) {
                Text(weekNumber)
                    .font(.system(size: 56, weight: .black, design: .monospaced))
                    .minimumScaleFactor(0.4)
                    .foregroundStyle(LinearGradient.accent)

                Text(dateRangeText)
                    .font(.system(.caption2, design: .default, weight: .medium))
                    .foregroundStyle(WatchAppTheme.heroDateRangeText)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)

                if isLeapYear {
                    Text("Leap Year")
                        .font(.system(size: 9, weight: .semibold))
                        .textCase(.uppercase)
                        .tracking(0.5)
                        .foregroundStyle(WatchAppTheme.leapBadgeText)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(WatchAppTheme.leapBadgeBackground)
                        .overlay(Capsule().strokeBorder(WatchAppTheme.leapBadgeBorder))
                        .clipShape(.capsule)
                }
            }
            .padding(.vertical, 16)
            .padding(.horizontal, 12)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel({
            let leapSuffix = isLeapYear ? ", \(String(localized: "Leap Year"))" : ""
            return "\(String(localized: "ISO Week")) \(weekNumber), \(dateRangeText)\(leapSuffix)"
        }())
    }
}

#Preview {
    let cal = Calendar(identifier: .iso8601)
    let monday = cal.date(from: DateComponents(weekday: 2, weekOfYear: 14, yearForWeekOfYear: 2026))!
    let sunday = cal.date(byAdding: .day, value: 6, to: monday)!

    WatchHeroCard(weekNumber: "14", weekStart: monday, weekEnd: sunday, isLeapYear: true)
        .padding()
        .background(WatchAppTheme.background)
}
