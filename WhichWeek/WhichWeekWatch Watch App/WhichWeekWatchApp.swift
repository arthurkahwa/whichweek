//
//  WhichWeekWatchApp.swift
//  WhichWeekWatch Watch App
//

import SwiftUI

@main
struct WhichWeekWatchApp: App {
    let dateManager = DateManager()

    var body: some Scene {
        WindowGroup {
            WatchWeekView()
                .environment(dateManager)
        }
    }
}
