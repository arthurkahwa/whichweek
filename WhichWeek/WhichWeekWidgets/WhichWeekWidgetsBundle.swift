//
//  WhichWeekWidgetsBundle.swift
//  WhichWeekWidgets
//
//  Created by Arthur Nsereko Kahwa on 2026-04-03.
//

import WidgetKit
import SwiftUI

@main
struct WhichWeekWidgetsBundle: WidgetBundle {
    var body: some Widget {
        WhichWeekWidgets()
        WhichWeekWidgetsControl()
        WhichWeekWidgetsLiveActivity()
    }
}
