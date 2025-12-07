//
//  DayDetailView.swift
//  LoveMinder
//
//  Created by Yaming Zhang on 12/6/25.
//

import SwiftUI

struct DayDetailView: View {
    @EnvironmentObject var store: BreakStore
    let date: Date
    let calendar = Calendar.current
    
    var body: some View {
        let dayStart = date.startOfDay()
        let dayEnd = dayStart.addingTimeInterval(86400)
        
        let records = store.records.compactMap { r -> BreakRecord? in
            if r.end > dayStart && r.start < dayEnd {
                return BreakRecord(id: r.id,
                                   start: max(r.start, dayStart),
                                   end: min(r.end, dayEnd))
            }
            return nil
        }
        .sorted { $0.start < $1.start }
        
        let totalBreak = records.reduce(0) { $0 + $1.duration }
        let wear = max(0, 24 - totalBreak/3600)
        
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
                // MARK: - Header Summary
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Break Time")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Text(totalBreak.formattedHHMMSS())
                                .font(.headline)
                        }
                        
                        Spacer()
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Retainer Worn")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Text(String(format: "%.2f h", wear))
                                .font(.headline)
                        }
                    }
                }
                .padding()
                .background(.ultraThinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                .shadow(color: .black.opacity(0.05), radius: 8, y: 4)
                
                // MARK: - Break Records
                if records.isEmpty {
                    Text("No break records for this day.")
                        .foregroundColor(.secondary)
                        .italic()
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .center)
                } else {
                    VStack(spacing: 12) {
                        ForEach(records) { r in
                            HStack(spacing: 12) {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(r.start, style: .time)
                                        .font(.subheadline)
                                        .fontWeight(.semibold)
                                    Text(r.end, style: .time)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                
                                Spacer()
                                
                                Text(r.duration.formattedHHMMSS())
                                    .font(.subheadline.monospacedDigit())
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(Color.accentColor.opacity(0.1))
                                    .clipShape(Capsule())
                            }
                            .padding(.horizontal)
                            .padding(.vertical, 8)
                            .background(.ultraThinMaterial)
                            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        }
                    }
                    .padding(.top, 4)
                }
                
                Spacer(minLength: 20)
            }
            .padding()
        }
    }
}
