//
//  PillTabSwitcher.swift
//  WhichWeek
//
//  Created by Arthur Nsereko Kahwa on 2026-04-03.
//

import SwiftUI

enum AppTab: String, CaseIterable {
    case week = "Week"
    case days = "Days"
}

struct PillTabSwitcher: View {
    @Binding var selected: AppTab

    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private var theme: AppTheme { AppTheme(colorScheme) }

    var body: some View {
        HStack(spacing: 2) {
            ForEach(AppTab.allCases, id: \.self) { tab in
                Button(LocalizedStringKey(tab.rawValue)) {
                    let animation: Animation? = reduceMotion
                        ? nil
                        : .spring(response: 0.3, dampingFraction: 0.7)
                    withAnimation(animation) {
                        selected = tab
                    }
                }
                .font(.subheadline)
                .fontWeight(.semibold)
                .padding(.horizontal, 24)
                .padding(.vertical, 10)
                .foregroundStyle(selected == tab ? Color.white : theme.secondaryText)
                .background {
                    if selected == tab {
                        Capsule()
                            .fill(LinearGradient.accent)
                            .shadow(color: .accentStart.opacity(0.40), radius: 8, y: 2)
                    }
                }
                .accessibilityIdentifier("tab-\(tab.rawValue.lowercased())")
                .accessibilityAddTraits(selected == tab ? [.isSelected] : [])
            }
        }
        .padding(4)
        .background {
            if colorScheme == .dark {
                Capsule()
                    .fill(.ultraThinMaterial)
                    .overlay(Capsule().strokeBorder(theme.surfaceBorder, lineWidth: 0.5))
            } else {
                Capsule()
                    .fill(Color.black.opacity(0.07))
                    .overlay(Capsule().strokeBorder(theme.surfaceBorder, lineWidth: 0.5))
            }
        }
        .accessibilityElement(children: .contain)
    }
}

#Preview {
    @Previewable @State var tab: AppTab = .week
    VStack {
        Spacer()
        PillTabSwitcher(selected: $tab)
        Spacer()
    }
    .appBackground()
}
