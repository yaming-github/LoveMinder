//
//  TimerManagerWrapper.swift
//  LoveMinder
//
//  Created by Yaming Zhang on 12/6/25.
//

import SwiftUI
import Combine   // <-- REQUIRED for ObservableObject + @Published

final class TimerManagerWrapper: ObservableObject {
    @Published var manager: TimerManager
    private var store: BreakStore?

    init() {
        manager = TimerManager(store: BreakStore()) // placeholder
    }

    func setStore(_ store: BreakStore) {
        guard self.store == nil else { return }
        self.store = store
        manager = TimerManager(store: store)
    }
}
