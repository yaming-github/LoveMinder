//
//  MainTabView.swift
//  LoveMinder
//
//  Created by Yaming Zhang on 12/6/25.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            TimerTabView()
                .tabItem { Label("Timer", systemImage: "timer") }
            
            AnalyticsTabView()
                .tabItem { Label("Analytics", systemImage: "calendar") }
        }
    }
}

#Preview {
    MainTabView()
        .environmentObject(BreakStore())
}
