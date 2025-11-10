//
//  NotificationView.swift
//  WatchLandmarks Watch App
//
//  Created by Garret Starke on 11/10/25.
//  Copyright © 2025 Apple. All rights reserved.
//

import SwiftUI

struct NotificationView: View {
    var title: String?
    var message: String?
    var landmark: Landmark?
    
    var body: some View {
        VStack {
            if let landmark {
                CircleImage(image:
                                landmark.image.resizable()).scaledToFit()
            }
            
            Text (title ?? "Unknown Landmark")
                .font(.headline)
                
            Divider()
            
            Text(message ?? "Your are within 5 miles of one of your favorite landmarks.")
                .font(.caption)
        }
    }
}

#Preview {
    NotificationView()
}
