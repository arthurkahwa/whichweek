//
//  ContentView.swift
//  WhichWeekWatch Watch App
//
//  Created by Arthur Nsereko Kahwa on 2026-04-04.
//

import SwiftUI

struct ContentView: View {
    @State private var currentDate = Date()
    private let calendar = Calendar(identifier: .iso8601)

    var weekNumber: Int {
        calendar.component(.weekOfYear, from: currentDate)
    }

    var yearForWeek: Int {
        calendar.component(.yearForWeekOfYear, from: currentDate)
    }

    var body: some View {
        VStack(spacing: 8) {
            Text("Week")
                .font(.caption)
                .foregroundStyle(.secondary)

            Text("\(weekNumber)")
                .font(.system(size: 54, weight: .bold))
                .lineLimit(1)

            Text("\(yearForWeek)")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(.secondary)
        }
        .containerRelativeFrame([.horizontal, .vertical])
    }
}

#Preview {
    ContentView()
}
