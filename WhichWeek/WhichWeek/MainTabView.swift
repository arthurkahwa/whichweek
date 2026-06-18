//
//  MainTabView.swift
//  WhichWeek
//
//  Created by Arthur Nsereko Kahwa on 2026-03-31.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab: AppTab = .week

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch selectedTab {
                case .week: WeekView()
                case .days: DaysView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            PillTabSwitcher(selected: $selectedTab)
                .padding(.bottom, 8)
        }
        .appBackground()
        .ignoresSafeArea(edges: .bottom)
    }
}

#Preview {
    MainTabView()
        .environment(DateManager())
}
