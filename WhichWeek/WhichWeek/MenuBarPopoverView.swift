//
//  MenuBarPopoverView.swift
//  WhichWeek
//
//  Created by Arthur Nsereko Kahwa on 2026-04-05.
//

import SwiftUI

#if os(macOS)
struct MenuBarPopoverView: View {
    @Environment(DateManager.self) private var dateManager

    var body: some View {
        ScrollView {
            VStack(spacing: 10) {
                WeekNumberDisplay(
                    weekNumber: dateManager.weekNumberText,
                    weekStart: dateManager.weekDateRange.lowerBound,
                    weekEnd: dateManager.weekDateRange.upperBound,
                    isLeapYear: dateManager.isLeapYear,
                    baseSize: 64
                )

                StepperRow(
                    label: "Week",
                    value: dateManager.weekNumberText,
                    onDecrement: { dateManager.selectWeek(dateManager.selectedWeek - 1) },
                    onIncrement: { dateManager.selectWeek(dateManager.selectedWeek + 1) },
                    accessibilityLabel: "Week number",
                    onAdjust: { direction in
                        switch direction {
                        case .increment: dateManager.selectWeek(dateManager.selectedWeek + 1)
                        case .decrement: dateManager.selectWeek(dateManager.selectedWeek - 1)
                        @unknown default: break
                        }
                    }
                )

                StepperRow(
                    label: "Year",
                    value: "\(dateManager.selectedYear)",
                    onDecrement: { dateManager.selectYear(dateManager.selectedYear - 1) },
                    onIncrement: { dateManager.selectYear(dateManager.selectedYear + 1) },
                    accessibilityLabel: "Year",
                    onAdjust: { direction in
                        switch direction {
                        case .increment: dateManager.selectYear(dateManager.selectedYear + 1)
                        case .decrement: dateManager.selectYear(dateManager.selectedYear - 1)
                        @unknown default: break
                        }
                    }
                )

                TodayButton { dateManager.resetToCurrentWeek() }
            }
            .padding(16)
            .padding(.bottom, 8)
        }
        .frame(width: 280)
        .fixedSize(horizontal: true, vertical: true)
        .appBackground()
    }
}

#Preview {
    MenuBarPopoverView()
        .environment(DateManager())
}
#endif
