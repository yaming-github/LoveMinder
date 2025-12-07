//
//  BreakRecord.swift
//  LoveMinder
//
//  Created by Yaming Zhang on 12/6/25.
//

import Foundation

struct BreakRecord: Identifiable, Codable {
    let id: UUID
    var start: Date
    var end: Date
    
    var duration: TimeInterval {
        end.timeIntervalSince(start)
    }
    
    init(id: UUID = UUID(), start: Date, end: Date) {
        self.id = id
        self.start = start
        self.end = end
    }
}

extension BreakRecord {
    func splitByDay(calendar: Calendar = .current) -> [BreakRecord] {
        var parts: [BreakRecord] = []
        var cursorStart = start
        
        guard start < end else { return [self] }
        
        while cursorStart < end {
            let dayEnd = calendar.startOfDay(for: cursorStart).addingTimeInterval(86400)
            let partEnd = min(dayEnd, end)
            parts.append(BreakRecord(id: id, start: cursorStart, end: partEnd))
            cursorStart = partEnd
        }
        
        return parts
    }
}
