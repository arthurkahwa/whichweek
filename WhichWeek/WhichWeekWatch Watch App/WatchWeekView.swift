//
//  WatchWeekView.swift
//  WhichWeekWatch Watch App
//

import SwiftUI

struct WatchWeekView: View {
    @Environment(DateManager.self) private var dateManager
    // Tracks the Digital Crown position. Kept in sync with selectedWeek.
    @State private var crownValue: Double = 0

    var body: some View {
        @Bindable var dateManager = dateManager

        ScrollView {
            VStack(spacing: 8) {
                WatchHeroCard(
                    weekNumber: dateManager.weekNumberText,
                    weekStart: dateManager.weekDateRange.lowerBound,
                    weekEnd: dateManager.weekDateRange.upperBound,
                    isLeapYear: dateManager.isLeapYear
                )

                WatchStepperRow(
                    label: "Week",
                    value: dateManager.weekNumberText,
                    onDecrement: { dateManager.selectWeek(dateManager.selectedWeek - 1) },
                    onIncrement: { dateManager.selectWeek(dateManager.selectedWeek + 1) },
                    accessibilityLabel: "Week number \(dateManager.selectedWeek)",
                    onAdjust: { direction in
                        switch direction {
                        case .increment: dateManager.selectWeek(dateManager.selectedWeek + 1)
                        case .decrement: dateManager.selectWeek(dateManager.selectedWeek - 1)
                        @unknown default: break
                        }
                    }
                )

                WatchStepperRow(
                    label: "Year",
                    value: "\(dateManager.selectedYear)",
                    onDecrement: { dateManager.selectYear(dateManager.selectedYear - 1) },
                    onIncrement: { dateManager.selectYear(dateManager.selectedYear + 1) },
                    accessibilityLabel: "Year \(dateManager.selectedYear)",
                    onAdjust: { direction in
                        switch direction {
                        case .increment: dateManager.selectYear(dateManager.selectedYear + 1)
                        case .decrement: dateManager.selectYear(dateManager.selectedYear - 1)
                        @unknown default: break
                        }
                    }
                )

                WatchTodayButton { dateManager.resetToCurrentWeek() }
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
        }
        // Crown rotates through valid weeks for the current year.
        // isContinuous: false means the Crown stops at the range boundaries.
        .digitalCrownRotation(
            $crownValue,
            from: 1.0,
            through: Double(dateManager.weeksInYear),
            by: 1.0,
            sensitivity: .medium,
            isContinuous: false,
            isHapticFeedbackEnabled: true
        )
        // Crown → DateManager
        .onChange(of: crownValue) { _, newValue in
            let week = Int(newValue.rounded())
            guard week != dateManager.selectedWeek else { return }
            dateManager.selectWeek(week)
        }
        // Stepper/Today button → Crown (keep Crown position in sync)
        .onChange(of: dateManager.selectedWeek) { _, newWeek in
            guard crownValue.rounded() != Double(newWeek) else { return }
            crownValue = Double(newWeek)
        }
        .onAppear {
            crownValue = Double(dateManager.selectedWeek)
        }
        .background(WatchAppTheme.background.ignoresSafeArea())
    }
}

#Preview {
    WatchWeekView()
        .environment(DateManager())
}
