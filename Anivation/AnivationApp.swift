//
//  AnivationApp.swift
//  Anivation
//
//  Created by Andrew Ushakov on 11/4/21.
//

import SwiftUI

@main
struct AnivationApp: App {
    let monitor = NetworkMonitor()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(monitor)
        }
    }
}
