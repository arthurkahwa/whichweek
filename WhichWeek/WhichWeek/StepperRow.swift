//
//  StepperRow.swift
//  WhichWeek
//
//  Created by Arthur Nsereko Kahwa on 2026-04-05.
//

import SwiftUI

struct StepperRow: View {
    let label: LocalizedStringKey
    let value: String
    let onDecrement: () -> Void
    let onIncrement: () -> Void
    let accessibilityLabel: LocalizedStringKey
    let onAdjust: (AccessibilityAdjustmentDirection) -> Void

    @Environment(\.colorScheme) private var colorScheme
    private var theme: AppTheme { AppTheme(colorScheme) }

    var body: some View {
        HStack {
            Text(label)
                .font(.caption)
                .fontWeight(.semibold)
                .textCase(.uppercase)
                .tracking(1)
                .foregroundStyle(theme.secondaryText)

            Spacer()

            HStack(spacing: 16) {
                Button(action: onDecrement) {
                    Image(systemName: "chevron.left")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(theme.secondaryText)
                        .frame(width: 28, height: 28)
                        .background(theme.surface)
                        .clipShape(.circle)
                }
                .buttonStyle(.plain)
                .accessibilityHidden(true)

                Text(value)
                    .font(.system(.title3, design: .monospaced, weight: .bold))
                    .foregroundStyle(theme.primaryText)
                    .frame(minWidth: 52, alignment: .center)

                Button(action: onIncrement) {
                    Image(systemName: "chevron.right")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(theme.secondaryText)
                        .frame(width: 28, height: 28)
                        .background(theme.surface)
                        .clipShape(.circle)
                }
                .buttonStyle(.plain)
                .accessibilityHidden(true)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(theme.surface)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .strokeBorder(theme.surfaceBorder)
        )
        .clipShape(.rect(cornerRadius: 16))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(accessibilityLabel)
        .accessibilityValue(value)
        .accessibilityHint(String(localized: "Swipe up or down to adjust"))
        .accessibilityAdjustableAction(onAdjust)
    }
}

#Preview {
    StepperRow(
        label: "Week",
        value: "14",
        onDecrement: {},
        onIncrement: {},
        accessibilityLabel: "Week number",
        onAdjust: { _ in }
    )
    .padding()
    .appBackground()
}
