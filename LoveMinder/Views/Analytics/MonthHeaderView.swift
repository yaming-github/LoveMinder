//
//  MonthHeaderView.swift
//  LoveMinder
//
//  Created by Yaming Zhang on 12/6/25.
//

import SwiftUI

struct MonthHeaderView: View {
    @Binding var currentMonth: Date
    let calendar = Calendar.current

    var body: some View {
        HStack {
            Button(action: {
                currentMonth = calendar.date(byAdding: .month, value: -1, to: currentMonth)!
            }) {
                Image(systemName: "chevron.left")
            }

            Spacer()

            Text(monthTitle(for: currentMonth))
                .font(.headline)

            Spacer()

            Button(action: {
                currentMonth = calendar.date(byAdding: .month, value: 1, to: currentMonth)!
            }) {
                Image(systemName: "chevron.right")
            }
        }
        .padding()
    }

    func monthTitle(for date: Date) -> String {
        let f = DateFormatter()
        f.dateFormat = "LLLL yyyy"
        return f.string(from: date)
    }
}
