//
//  UpsideDownLayout.swift
//  WhichWeek
//
//  Created by Arthur Nsereko Kahwa on 2026-04-02.
//

import SwiftUI

struct UpsideDownLayout: View {
    @Environment(DateManager.self) private var dateManager
    @Environment(\.colorScheme) private var colorScheme

    private var theme: AppTheme { AppTheme(colorScheme) }

    var body: some View {
        @Bindable var dateManager = dateManager

        ScrollView {
            VStack(spacing: 12) {
                TodayButton { dateManager.selectedDate = .now }
                    .rotationEffect(.degrees(180))

                WeekYearPickers()
                    .rotationEffect(.degrees(180))

                DatePicker(
                    "Week Dates",
                    selection: $dateManager.selectedDate,
                    displayedComponents: [.date]
                )
                .datePickerStyle(.graphical)
                .labelsHidden()
                .padding(8)
                .background(theme.surface)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(theme.surfaceBorder)
                )
                .clipShape(.rect(cornerRadius: 16))
                .accessibilityLabel("Week Dates")
                .rotationEffect(.degrees(180))

                WeekNumberDisplay(
                    weekNumber: dateManager.weekNumberText,
                    weekStart: dateManager.weekDateRange.lowerBound,
                    weekEnd: dateManager.weekDateRange.upperBound,
                    isLeapYear: dateManager.isLeapYear
                )
                .rotationEffect(.degrees(180))

                Color.clear.frame(height: AppTheme.pillClearance)
                    .accessibilityHidden(true)
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
        }
        .scrollBounceBehavior(.basedOnSize)
    }
}

#Preview {
    UpsideDownLayout()
        .environment(DateManager())
        .appBackground()
}
