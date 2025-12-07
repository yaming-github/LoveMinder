//
//  AnalyticsTabView.swift
//  LoveMinder
//
//  Created by Yaming Zhang on 12/6/25.
//

import SwiftUI

struct AnalyticsTabView: View {
    @EnvironmentObject var store: BreakStore

    @State private var selectedMonth = Date()
    @State private var selectedDate: Date? = Date()

    var body: some View {
        NavigationView {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {

                    // MARK: - Calendar Card
                    VStack(spacing: 12) {

                        MonthHeaderView(currentMonth: $selectedMonth)

                        Divider()

                        MonthGridView(month: $selectedMonth, selectedDate: $selectedDate)
                    }
                    .padding()
                    .background(.ultraThinMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                    .shadow(color: .black.opacity(0.05), radius: 8, y: 4)
                    .padding(.horizontal)


                    // MARK: - Daily Summary Card
                    if let s = selectedDate {
                        VStack(alignment: .leading, spacing: 12) {

                            Text(s.formatted(date: .long, time: .omitted))
                                .font(.title3)
                                .fontWeight(.semibold)

                            Divider()

                            DayDetailView(date: s)
                        }
                        .padding()
                        .background(.ultraThinMaterial)
                        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                        .shadow(color: .black.opacity(0.05), radius: 8, y: 4)
                        .padding(.horizontal)
                    }

                    Spacer(minLength: 20)
                }
                .padding(.top)
            }
            .navigationTitle("Analytics")
            .navigationBarTitleDisplayMode(.large)
            .background(Color(.systemGroupedBackground))
        }
    }
}

#Preview {
    AnalyticsTabView()
        .environmentObject(BreakStore.preview)
}
