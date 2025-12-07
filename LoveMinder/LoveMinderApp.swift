//
//  LoveMinderApp.swift
//  LoveMinder
//
//  Created by Yaming Zhang on 12/6/25.
//

import SwiftUI

@main
struct LoveMinderApp: App {
    @StateObject private var store = BreakStore()

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(store)
        }
    }
}
