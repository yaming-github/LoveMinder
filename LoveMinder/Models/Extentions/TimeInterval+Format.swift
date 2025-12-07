//
//  TimeInterval+Format.swift
//  LoveMinder
//
//  Created by Yaming Zhang on 12/6/25.
//

import Foundation

extension TimeInterval {
    func formattedHHMMSS() -> String {
        let total = Int(self)
        let h = total / 3600
        let m = (total % 3600) / 60
        let s = total % 60
        
        if h > 0 {
            return String(format: "%02d:%02d:%02d", h, m, s)
        } else {
            return String(format: "%02d:%02d", m, s)
        }
    }
}
