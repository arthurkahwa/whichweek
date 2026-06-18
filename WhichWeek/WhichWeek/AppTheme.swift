//
//  AppTheme.swift
//  WhichWeek
//
//  Created by Arthur Nsereko Kahwa on 2026-04-03.
//

import SwiftUI

/// Lightweight value type that resolves adaptive design tokens for the current
/// color scheme. Initialise from `@Environment(\.colorScheme)` in each view.
///
/// Usage:
///   @Environment(\.colorScheme) private var colorScheme
///   private var theme: AppTheme { AppTheme(colorScheme) }
struct AppTheme {
    let isDark: Bool

    init(_ scheme: ColorScheme) {
        isDark = scheme == .dark
    }

    // MARK: - Backgrounds

    var background: Color {
        isDark
            ? Color(red: 0.031, green: 0.051, blue: 0.102) // #080d1a deep slate
            : Color(red: 0.933, green: 0.945, blue: 0.969) // #eef1f7 cool blue-white
    }

    var surface: Color {
        isDark ? Color.white.opacity(0.06) : Color.white
    }

    var surfaceBorder: Color {
        isDark ? Color.white.opacity(0.10) : Color(red: 0.310, green: 0.275, blue: 0.898).opacity(0.12)
    }

    // MARK: - Text

    var primaryText: Color {
        isDark ? .white : Color(red: 0.086, green: 0.098, blue: 0.137) // #161824
    }

    var secondaryText: Color {
        isDark ? Color.white.opacity(0.45) : Color(red: 0.310, green: 0.357, blue: 0.541).opacity(0.65)
    }

    // MARK: - Hero card

    /// Cool blue-tinted card surface used in light mode behind the week number.
    var heroCardLightBackground: Color {
        Color(red: 0.957, green: 0.965, blue: 0.988) // #f4f6fc
    }

    /// "ISO Week" label colour inside the hero card.
    var heroLabelText: Color {
        isDark
            ? Color.white.opacity(0.70)
            : Color(red: 0.216, green: 0.188, blue: 0.635) // #3730a3 deep indigo
    }

    /// Date-range label colour inside the hero card.
    var heroDateRangeText: Color {
        isDark
            ? Color.white.opacity(0.85)
            : Color(red: 0.310, green: 0.357, blue: 0.541) // #4f5b8a slate-blue
    }

    // MARK: - Layout constants

    /// Vertical clearance to reserve at the bottom of scrollable content so
    /// it doesn't disappear under the floating pill navigation bar.
    static let pillClearance: CGFloat = 80

    // MARK: - Leap year badge

    var leapBadgeBackground: Color {
        isDark
            ? Color(red: 0.024, green: 0.714, blue: 0.831).opacity(0.15) // cyan tint
            : Color(red: 0.024, green: 0.714, blue: 0.831).opacity(0.10)
    }

    var leapBadgeBorder: Color {
        isDark
            ? Color(red: 0.024, green: 0.714, blue: 0.831).opacity(0.40)
            : Color(red: 0.024, green: 0.714, blue: 0.831).opacity(0.35)
    }

    var leapBadgeText: Color {
        isDark
            ? Color(red: 0.133, green: 0.827, blue: 0.933) // #22d3ee bright cyan
            : Color(red: 0.055, green: 0.455, blue: 0.565) // #0e7490 deep cyan
    }
}

// MARK: - Accent (non-adaptive — same in both modes)

extension Color {
    static let accentStart = Color(red: 0.310, green: 0.275, blue: 0.898) // #4F46E5 indigo
    static let accentEnd   = Color(red: 0.024, green: 0.714, blue: 0.831) // #06B6D4 cyan
}

extension LinearGradient {
    static let accent = LinearGradient(
        colors: [.accentStart, .accentEnd],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

// MARK: - View modifier

private struct AppBackgroundModifier: ViewModifier {
    @Environment(\.colorScheme) private var colorScheme

    func body(content: Content) -> some View {
        content
            .background(AppTheme(colorScheme).background.ignoresSafeArea())
    }
}

extension View {
    /// Applies the app's adaptive full-bleed background colour.
    func appBackground() -> some View {
        modifier(AppBackgroundModifier())
    }
}
