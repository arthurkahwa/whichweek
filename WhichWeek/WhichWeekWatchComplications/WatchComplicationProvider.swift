//
//  WatchComplicationProvider.swift
//  WhichWeekWatchComplications
//

import WidgetKit

// WatchComplicationEntry and WatchComplicationDataSource are defined in
// WatchComplicationDataSource.swift (Foundation-only) so they can be
// compiled directly into WhichWeekWatchTests without linking the extension.

extension WatchComplicationEntry: TimelineEntry {}

// MARK: - WidgetKit provider

struct WatchComplicationProvider: TimelineProvider {
    private let dataSource = WatchComplicationDataSource()

    func placeholder(in context: Context) -> WatchComplicationEntry {
        dataSource.makeEntry(for: .now)
    }

    func getSnapshot(in context: Context, completion: @escaping (WatchComplicationEntry) -> Void) {
        completion(dataSource.makeEntry(for: .now))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<WatchComplicationEntry>) -> Void) {
        let entries = dataSource.entries(from: .now, count: 8)
        let lastDate = entries.last!.date
        let nextRefresh = Calendar(identifier: .iso8601).date(byAdding: .day, value: 7, to: lastDate)!
        completion(Timeline(entries: entries, policy: .after(nextRefresh)))
    }
}
