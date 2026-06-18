//
//  WhichWeekWidgetsLiveActivity.swift
//  WhichWeekWidgets
//
//  Created by Arthur Nsereko Kahwa on 2026-04-03.
//

import ActivityKit
import WidgetKit
import SwiftUI

struct WhichWeekWidgetsAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        // Dynamic stateful properties about your activity go here!
        var emoji: String
    }

    // Fixed non-changing properties about your activity go here!
    var name: String
}

struct WhichWeekWidgetsLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: WhichWeekWidgetsAttributes.self) { context in
            // Lock screen/banner UI goes here
            VStack {
                Text("Hello \(context.state.emoji)")
            }
            .activityBackgroundTint(Color.cyan)
            .activitySystemActionForegroundColor(Color.black)

        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI goes here.  Compose the expanded UI through
                // various regions, like leading/trailing/center/bottom
                DynamicIslandExpandedRegion(.leading) {
                    Text("Leading")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("Trailing")
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text("Bottom \(context.state.emoji)")
                    // more content
                }
            } compactLeading: {
                Text("L")
            } compactTrailing: {
                Text("T \(context.state.emoji)")
            } minimal: {
                Text(context.state.emoji)
            }
            .widgetURL(URL(string: "http://www.apple.com"))
            .keylineTint(Color.red)
        }
    }
}

extension WhichWeekWidgetsAttributes {
    fileprivate static var preview: WhichWeekWidgetsAttributes {
        WhichWeekWidgetsAttributes(name: "World")
    }
}

extension WhichWeekWidgetsAttributes.ContentState {
    fileprivate static var smiley: WhichWeekWidgetsAttributes.ContentState {
        WhichWeekWidgetsAttributes.ContentState(emoji: "😀")
     }
     
     fileprivate static var starEyes: WhichWeekWidgetsAttributes.ContentState {
         WhichWeekWidgetsAttributes.ContentState(emoji: "🤩")
     }
}

#Preview("Notification", as: .content, using: WhichWeekWidgetsAttributes.preview) {
   WhichWeekWidgetsLiveActivity()
} contentStates: {
    WhichWeekWidgetsAttributes.ContentState.smiley
    WhichWeekWidgetsAttributes.ContentState.starEyes
}
