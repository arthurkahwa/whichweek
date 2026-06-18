//
//  WatchTodayButton.swift
//  WhichWeekWatch Watch App
//

import SwiftUI

struct WatchTodayButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text("Today")
                .font(.headline)
                .fontWeight(.bold)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .foregroundStyle(.white)
                .background(LinearGradient.accent)
                .clipShape(.rect(cornerRadius: 12))
                .shadow(color: .accentStart.opacity(0.40), radius: 12, y: 2)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Go to today")
    }
}
