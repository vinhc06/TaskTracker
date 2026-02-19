//  CategoryTimeSummaryView.swift
//  TaskTracker
//  Sum estimated minutes grouped by category.

import SwiftUI

struct CategoryTimeSummaryView: View {
    @EnvironmentObject private var store: TaskStore

    var body: some View {
        List {
            Section("Estimated Time by Category") {
                ForEach(store.totalMinutesByCategory(), id: \.0) { pair in
                    let category = pair.0
                    let minutes = pair.1
                    HStack {
                        Label(category.name, systemImage: "timer")
                        Spacer()
                        Text(Fmt.hrsMins(from: minutes)).fontWeight(.semibold)
                    }
                }
            }
        }
        .navigationTitle("Time Summary")
    }
}
