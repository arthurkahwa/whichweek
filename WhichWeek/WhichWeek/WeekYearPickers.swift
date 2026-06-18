//
//  WeekYearPickers.swift
//  WhichWeek
//
//  Created by Arthur Nsereko Kahwa on 2026-04-02.
//

import SwiftUI

struct WeekYearPickers: View {
    @Environment(DateManager.self) private var dateManager

    var body: some View {
        VStack(spacing: 10) {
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
        }
    }
}

#Preview {
    WeekYearPickers()
        .environment(DateManager())
        .padding()
        .appBackground()
}
