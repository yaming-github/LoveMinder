//
//  TimerTabView.swift
//  LoveMinder
//
//  Created by Yaming Zhang on 12/6/25.
//

import SwiftUI

struct TimerTabView: View {
    @EnvironmentObject var store: BreakStore
    @StateObject private var wrapper = TimerManagerWrapper()
    
    var body: some View {
        TimerView()
            .environmentObject(wrapper.manager)
            .onAppear {
                wrapper.setStore(store)
            }
    }
}
