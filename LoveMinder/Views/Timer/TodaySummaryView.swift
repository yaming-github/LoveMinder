//
//  TodaySummaryView.swift
//  LoveMinder
//
//  Created by Yaming Zhang on 12/6/25.
//

import SwiftUI

struct TodaySummaryView: View {
    @EnvironmentObject var store: BreakStore
    
    var body: some View {
        let today = Date().startOfDay()
        let dayEnd = today.addingTimeInterval(86400)
        
        let totalBreak = store.records.reduce(0.0) { sum, r in
            if r.end > today && r.start < dayEnd {
                let start = max(r.start, today)
                let end = min(r.end, dayEnd)
                return sum + end.timeIntervalSince(start)
            }
            return sum
        }
        
        let wear = max(0, 24 - totalBreak/3600)
        
        return VStack(spacing: 4) {
            Text("Today")
                .font(.headline)
            HStack {
                VStack {
                    Text(totalBreak.formattedHHMMSS())
                        .font(.title2.monospacedDigit())
                    Text("Break")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                Spacer()
                VStack {
                    Text(String(format: "%.2f h", wear))
                        .font(.title2.monospacedDigit())
                    Text("Worn")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .padding(.horizontal)
    }
}
