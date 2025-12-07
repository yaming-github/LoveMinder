//
//  MonthGridView.swift
//  LoveMinder
//
//  Created by Yaming Zhang on 12/6/25.
//

import SwiftUI

struct MonthGridView: View {
    @Binding var month: Date
    @Binding var selectedDate: Date?
    
    @EnvironmentObject var store: BreakStore
    let calendar = Calendar.current
    
    let columns = Array(repeating: GridItem(.flexible()), count: 7)

    var body: some View {
        let dates = generateDates()
        
        VStack {
            // Weekdays
            HStack {
                ForEach(calendar.shortWeekdaySymbols, id: \.self) {
                    Text($0.prefix(2))
                        .frame(maxWidth: .infinity)
                        .font(.caption)
                }
            }
            
            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(dates, id: \.self) { date in
                    Button {
                        // Check which month the clicked date belongs to
                        if !calendar.isDate(date, equalTo: month, toGranularity: .month) {
                            if date < month {
                                // Previous month
                                month = calendar.date(byAdding: .month, value: -1, to: month)!
                            } else {
                                // Next month
                                month = calendar.date(byAdding: .month, value: 1, to: month)!
                            }
                        }
                        
                        selectedDate = date
                    } label: {
                        VStack(spacing: 4) {
                            Text("\(calendar.component(.day, from: date))")
                                .foregroundColor(
                                    selectedDate != nil && calendar.isDate(date, inSameDayAs: selectedDate!) ?
                                    .white : (calendar.isDate(date, equalTo: month, toGranularity: .month) ? .primary : .secondary)
                                )
                                .frame(width: 30, height: 30)
                                .background(
                                    Circle()
                                        .fill(
                                            selectedDate != nil && calendar.isDate(date, inSameDayAs: selectedDate!) ?
                                            Color.red : Color.clear
                                        )
                                )
                            
                            let total = totalBreakSeconds(on: date)
                            Text(total > 0 ? String(format: "%.1fh", total/3600) : "")
                                .font(.caption2)
                                .frame(height: 16)          // fixed height
                                .frame(maxWidth: .infinity)
                                .background(total > 0 ? Color(.systemGray5) : Color.clear)
                                .cornerRadius(6)
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(.horizontal)
    }
    
    func generateDates() -> [Date] {
        guard let monthStart = calendar.date(from: calendar.dateComponents([.year, .month], from: month)) else { return [] }
        
        // Number of days in the month
        let range = calendar.range(of: .day, in: .month, for: monthStart)!
        let numberOfDaysInMonth = range.count
        
        // First weekday offset
        let firstWeekday = calendar.component(.weekday, from: monthStart)
        var offset = firstWeekday - calendar.firstWeekday
        if offset < 0 { offset += 7 }
        
        // Start date of the grid (including previous month)
        let startDate = calendar.date(byAdding: .day, value: -offset, to: monthStart)!
        
        // Total number of days including leading and trailing to fill complete weeks
        let totalDays = numberOfDaysInMonth + offset
        let extraDays = (7 - (totalDays % 7)) % 7
        
        let dates = (0..<(totalDays + extraDays)).compactMap {
            calendar.date(byAdding: .day, value: $0, to: startDate)
        }
        
        return dates
    }
    
    func totalBreakSeconds(on date: Date) -> TimeInterval {
        let start = date.startOfDay()
        let end = start.addingTimeInterval(86400)
        
        return store.records.reduce(0) { sum, r in
            if r.end > start && r.start < end {
                let s = max(r.start, start)
                let e = min(r.end, end)
                return sum + e.timeIntervalSince(s)
            }
            return sum
        }
    }
}
