//
//  WeekView.swift
//  WhichWeek
//
//  Created by Arthur Nsereko Kahwa on 2026-03-31.
//

import SwiftUI

struct WeekView: View {
    @Environment(DateManager.self) private var dateManager

    #if os(iOS)
    @State private var orientation = UIDevice.current.orientation
    #endif

    private enum LayoutMode {
        case portrait, upsideDown, landscape
    }

    private var layoutMode: LayoutMode {
        #if os(iOS)
        switch orientation {
        case .landscapeLeft, .landscapeRight:
            return .landscape
        case .portraitUpsideDown:
            return .upsideDown
        default:
            return .portrait
        }
        #else
        return .portrait
        #endif
    }

    var body: some View {
        Group {
            switch layoutMode {
            case .portrait:
                PortraitLayout()
            case .upsideDown:
                UpsideDownLayout()
            case .landscape:
                LandscapeLayout()
            }
        }
        #if os(macOS)
        .fixedSize()
        #endif
        #if os(iOS)
        .task {
            for await _ in NotificationCenter.default.notifications(named: UIDevice.orientationDidChangeNotification) {
                let newOrientation = UIDevice.current.orientation
                if newOrientation.isValidInterfaceOrientation {
                    orientation = newOrientation
                }
            }
        }
        #endif
    }
}

#Preview {
    WeekView()
        .environment(DateManager())
}
