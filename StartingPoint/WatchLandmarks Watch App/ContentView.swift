//
//  ContentView.swift
//  WatchLandmarks Watch App
//
//  Created by Garret Starke on 10/20/25.
//  Copyright © 2025 Apple. All rights reserved.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        LandmarkList()
            .task {
                let center = UNUserNotificationCenter.current()
                _ = try? await center.requestAuthorization(
                        options: [.alert, .badge, .sound])
            }
    }
}

#Preview {
    ContentView()
        .environment(ModelData())
}
