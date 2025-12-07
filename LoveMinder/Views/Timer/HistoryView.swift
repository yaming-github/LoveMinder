//
//  HistoryView.swift
//  LoveMinder
//
//  Created by Yaming Zhang on 12/6/25.
//

import SwiftUI

struct HistoryView: View {
    @EnvironmentObject var store: BreakStore
    @State private var toDelete: BreakRecord?

    var body: some View {
        List {
            ForEach(store.records) { r in
                VStack(alignment: .leading) {
                    HStack {
                        Text(r.start, style: .time)
                        Text("—")
                        Text(r.end, style: .time)
                        Spacer()
                        Text(r.duration.formattedHHMMSS())
                            .monospacedDigit()
                    }
                    Text(r.start, style: .date)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .swipeActions {
                    Button(role: .destructive) {
                        toDelete = r
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                }
            }
        }
        .confirmationDialog("Delete record?", isPresented: .init(
            get: { toDelete != nil },
            set: { if !$0 { toDelete = nil } }
        )) {
            Button("Delete", role: .destructive) {
                if let r = toDelete { store.delete(r) }
                toDelete = nil
            }
        }
        .navigationTitle("History")
    }
}
