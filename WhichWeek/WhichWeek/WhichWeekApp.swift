//
//  WhichWeekApp.swift
//  WhichWeek
//
//  Created by Arthur Nsereko Kahwa on 2026-03-31.
//

import SwiftUI

@main
struct WhichWeekApp: App {
    let dateManager = DateManager()

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environment(dateManager)
        }
        #if os(macOS)
        .windowResizability(.contentSize)
        #endif

        #if os(macOS)
        MenuBarExtra {
            MenuBarPopoverView()
                .environment(dateManager)
        } label: {
            Text("W\(dateManager.weekNumberText)")
                .font(.system(.body, design: .monospaced, weight: .heavy))
                .overlay(
                    LinearGradient.accent
                        .mask(
                            Text("W\(dateManager.weekNumberText)")
                                .font(.system(.body, design: .monospaced, weight: .heavy))
                        )
                )
        }
        .menuBarExtraStyle(.window)
        #endif
    }
}
