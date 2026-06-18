//
//  LandscapeLayout.swift
//  WhichWeek
//
//  Created by Arthur Nsereko Kahwa on 2026-04-02.
//

import SwiftUI

struct LandscapeLayout: View {
    @Environment(DateManager.self) private var dateManager
    @Environment(\.colorScheme) private var colorScheme

    private var theme: AppTheme { AppTheme(colorScheme) }

    var body: some View {
        @Bindable var dateManager = dateManager

        HStack(alignment: .top, spacing: 16) {
            WeekNumberDisplay(
                weekNumber: dateManager.weekNumberText,
                weekStart: dateManager.weekDateRange.lowerBound,
                weekEnd: dateManager.weekDateRange.upperBound,
                isLeapYear: dateManager.isLeapYear
            )
            .frame(maxHeight: .infinity, alignment: .center)

            VStack(spacing: 12) {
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

                TodayButton { dateManager.selectedDate = .now }
            }

            WeekYearPickers()
                .frame(maxHeight: .infinity, alignment: .center)
        }
        .padding(20)
    }
}

#Preview {
    LandscapeLayout()
        .environment(DateManager())
        .appBackground()
}
