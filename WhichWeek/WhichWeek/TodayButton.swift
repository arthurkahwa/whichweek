//
//  TodayButton.swift
//  WhichWeek
//
//  Created by Arthur Nsereko Kahwa on 2026-04-03.
//

import SwiftUI

struct TodayButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text("Today")
                .font(.headline)
                .fontWeight(.bold)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .foregroundStyle(.white)
                .background(LinearGradient.accent)
                .clipShape(.rect(cornerRadius: 16))
                .shadow(color: .accentStart.opacity(0.40), radius: 20, y: 4)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(String(localized: "Go to today"))
        .accessibilityHint(String(localized: "Resets the selected date to today's week"))
        .accessibilityAddTraits(.isButton)
    }
}

#Preview {
    TodayButton { }
        .padding()
        .appBackground()
}
