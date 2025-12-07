//
//  TimerView.swift
//  LoveMinder
//
//  Created by Yaming Zhang on 12/6/25.
//

import SwiftUI

struct TimerView: View {
    @EnvironmentObject var store: BreakStore
    @EnvironmentObject var timer: TimerManager
    
    var body: some View {
        NavigationView {
            VStack(spacing: 32) {
                
                ZStack {
                    Circle()
                        .stroke(Color.gray.opacity(0.2), lineWidth: 12)
                        .frame(width: 220, height: 220)
                    
                    VStack {
                        if case .breaking = timer.status {
                            Text(timer.elapsed.formattedHHMMSS())
                                .font(.system(size: 36, weight: .semibold, design: .monospaced))
                            Text("Break in progress")
                                .foregroundColor(.secondary)
                        } else {
                            Text("Start")
                                .font(.system(size: 36, weight: .semibold))
                            Text("Not breaking")
                                .foregroundColor(.secondary)
                        }
                    }
                }
                .padding(.top, 20)
                
                HStack(spacing: 20) {
                    if case .breaking = timer.status {
                        Button("Stop") {
                            timer.stopBreak()
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    } else {
                        Button("Start") {
                            timer.startBreak()
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                    
                    NavigationLink(destination: HistoryView()) {
                        Text("History")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color(.systemGray5))
                            .cornerRadius(12)
                    }
                }
                .padding(.horizontal)
                
                TodaySummaryView()
                    .padding(.top)
                
                Spacer()
            }
            .navigationTitle("Retainer Timer")
        }
    }
}
