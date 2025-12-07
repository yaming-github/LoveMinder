//
//  TimerManager.swift
//  LoveMinder
//
//  Created by Yaming Zhang on 12/6/25.
//

import Foundation
import Combine

final class TimerManager: ObservableObject {
    enum Status {
        case idle
        case breaking(start: Date)
    }
    
    @Published private(set) var status: Status = .idle
    @Published var elapsed: TimeInterval = 0
    
    private var timer: Timer?
    private let store: BreakStore
    
    private let activeStartKey = "activeBreakStart"
    
    init(store: BreakStore) {
        self.store = store
        restoreActive()
        startLoop()
    }
    
    private func startLoop() {
        timer = Timer.scheduledTimer(withTimeInterval: 0.2, repeats: true) { [weak self] _ in
            guard let self else { return }
            
            if case .breaking(let start) = status {
                elapsed = Date().timeIntervalSince(start)
            }
        }
    }
    
    func startBreak() {
        let start = Date()
        status = .breaking(start: start)
        UserDefaults.standard.set(start.timeIntervalSince1970, forKey: activeStartKey)
    }
    
    func stopBreak() {
        guard case .breaking(let start) = status else { return }
        
        let end = Date()
        store.add(BreakRecord(start: start, end: end))
        
        status = .idle
        elapsed = 0
        UserDefaults.standard.removeObject(forKey: activeStartKey)
    }
    
    private func restoreActive() {
        let t = UserDefaults.standard.double(forKey: activeStartKey)
        if t > 0 {
            let start = Date(timeIntervalSince1970: t)
            if start < Date() {
                status = .breaking(start: start)
            } else {
                UserDefaults.standard.removeObject(forKey: activeStartKey)
            }
        }
    }
}
