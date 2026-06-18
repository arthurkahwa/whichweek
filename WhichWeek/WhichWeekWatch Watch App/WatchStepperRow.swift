//
//  WatchStepperRow.swift
//  WhichWeekWatch Watch App
//

import SwiftUI

struct WatchStepperRow: View {
    let label: LocalizedStringKey
    let value: String
    let onDecrement: () -> Void
    let onIncrement: () -> Void
    let accessibilityLabel: String
    let onAdjust: (AccessibilityAdjustmentDirection) -> Void

    var body: some View {
        HStack {
            Text(label)
                .font(.system(size: 10, weight: .semibold))
                .textCase(.uppercase)
                .tracking(0.5)
                .foregroundStyle(WatchAppTheme.secondaryText)

            Spacer()

            HStack(spacing: 10) {
                Button(action: onDecrement) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(WatchAppTheme.secondaryText)
                        .frame(width: 26, height: 26)
                        .background(WatchAppTheme.surface)
                        .clipShape(.circle)
                }
                .buttonStyle(.plain)
                .accessibilityHidden(true)

                Text(value)
                    .font(.system(.callout, design: .monospaced, weight: .bold))
                    .foregroundStyle(WatchAppTheme.primaryText)
                    .frame(minWidth: 40, alignment: .center)

                Button(action: onIncrement) {
                    Image(systemName: "chevron.right")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(WatchAppTheme.secondaryText)
                        .frame(width: 26, height: 26)
                        .background(WatchAppTheme.surface)
                        .clipShape(.circle)
                }
                .buttonStyle(.plain)
                .accessibilityHidden(true)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(WatchAppTheme.surface)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .strokeBorder(WatchAppTheme.surfaceBorder)
        )
        .clipShape(.rect(cornerRadius: 12))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(accessibilityLabel)
        .accessibilityAdjustableAction(onAdjust)
    }
}
