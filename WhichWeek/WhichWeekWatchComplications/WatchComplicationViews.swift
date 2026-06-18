//
//  WatchComplicationViews.swift
//  WhichWeekWatchComplications
//

import WidgetKit
import SwiftUI

// MARK: - Entry view dispatcher

struct WatchComplicationEntryView: View {
    @Environment(\.widgetFamily) private var family
    let entry: WatchComplicationEntry

    var body: some View {
        switch family {
        case .accessoryCircular:
            AccessoryCircularView(entry: entry)
        case .accessoryRectangular:
            AccessoryRectangularView(entry: entry)
        case .accessoryCorner:
            AccessoryCornerView(entry: entry)
        case .accessoryInline:
            AccessoryInlineView(entry: entry)
        default:
            Text(entry.weekNumber)
                .font(.system(.body, design: .monospaced, weight: .black))
        }
    }
}

// MARK: - .accessoryCircular

/// Circle slot: large week number + "WK" label.
private struct AccessoryCircularView: View {
    let entry: WatchComplicationEntry

    var body: some View {
        ZStack {
            AccessoryWidgetBackground()
            VStack(spacing: 0) {
                Text(entry.weekNumber)
                    .font(.system(.title2, design: .monospaced, weight: .black))
                    .minimumScaleFactor(0.5)
                Text("WK")
                    .font(.system(size: 9, weight: .bold))
                    .foregroundStyle(.secondary)
            }
        }
    }
}

// MARK: - .accessoryRectangular

/// Wide rectangle: week number + date range + optional leap badge.
private struct AccessoryRectangularView: View {
    let entry: WatchComplicationEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text(entry.weekNumber)
                    .font(.system(.title, design: .monospaced, weight: .black))
                if entry.isLeapYear {
                    Text("◆")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
            Text(entry.dateRange)
                .font(.caption2)
                .foregroundStyle(.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

// MARK: - .accessoryCorner

/// Corner slot: week number in centre, "WK" gauge label in arc.
private struct AccessoryCornerView: View {
    let entry: WatchComplicationEntry

    var body: some View {
        Text(entry.weekNumber)
            .font(.system(.title3, design: .monospaced, weight: .black))
            .widgetLabel("WK")
    }
}

// MARK: - .accessoryInline

/// Single-line slot: "Week 14".
private struct AccessoryInlineView: View {
    let entry: WatchComplicationEntry

    var body: some View {
        Text("Week \(entry.weekNumber)")
    }
}
