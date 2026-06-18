//
//  WatchAppTheme.swift
//  WhichWeekWatch Watch App
//

import SwiftUI

/// Design tokens for the Watch app.
/// The Watch interface is always dark, so no adaptive branching is needed.
struct WatchAppTheme {
    static let background    = Color(red: 0.051, green: 0.051, blue: 0.102) // #0d0d1a
    static let surface       = Color.white.opacity(0.08)
    static let surfaceBorder = Color.white.opacity(0.12)
    static let primaryText   = Color.white
    static let secondaryText = Color.white.opacity(0.50)
    static let heroDateRangeText = Color.white.opacity(0.85)

    static let leapBadgeBackground = Color.accentEnd.opacity(0.15)
    static let leapBadgeBorder     = Color.accentEnd.opacity(0.40)
    static let leapBadgeText       = Color.accentEnd
}

// MARK: - Accent colours (same values as AppTheme.swift on iOS; redefined here
// so the Watch target has no dependency on the iOS-only AppTheme.swift)

extension Color {
    static let accentStart = Color(red: 0.914, green: 0.271, blue: 0.376) // #e94560
    static let accentEnd   = Color(red: 0.961, green: 0.651, blue: 0.137) // #f5a623
}

extension LinearGradient {
    static let accent = LinearGradient(
        colors: [.accentStart, .accentEnd],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}
