//
//  WhichWeekWatchComplicationsBundle.swift
//  WhichWeekWatchComplications
//

import WidgetKit
import SwiftUI

@main
struct WhichWeekWatchComplicationsBundle: WidgetBundle {
    var body: some Widget {
        WhichWeekWatchComplication()
    }
}

struct WhichWeekWatchComplication: Widget {
    let kind = "WhichWeekWatchComplication"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: WatchComplicationProvider()) { entry in
            WatchComplicationEntryView(entry: entry)
                .widgetURL(URL(string: "whichweek://today"))
        }
        .configurationDisplayName("Which Week")
        .description("Shows the current ISO week number.")
        .supportedFamilies([
            .accessoryCircular,
            .accessoryRectangular,
            .accessoryCorner,
            .accessoryInline
        ])
    }
}
