//  ContentView.swift
//  TaskTracker
//  Purpose: App tabs and navigation containers.
//  Primary Preview/Run Device: iPhone 15 Pro (mobile).
//  Theme: Blue & White via .tint(.blue).

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            NavigationStack {
                TaskListView()
            }
            .tabItem { Label("Tasks", systemImage: "checklist") }

            NavigationStack {
                AddEditTaskView(mode: .add)
            }
            .tabItem { Label("Add", systemImage: "plus.circle") }

            NavigationStack {
                CategoryManagerView()
            }
            .tabItem { Label("Categories", systemImage: "tag") }

            NavigationStack {
                CategoryTimeSummaryView()  // Extra Credit tab
            }
            .tabItem { Label("Summary", systemImage: "timer") }

            NavigationStack {
                CompletedTasksView()       // Optional
            }
            .tabItem { Label("Completed", systemImage: "checkmark.seal") }
        }
        .tint(.blue) // blue and white palette
    }
}

#Preview {
    ContentView()
        .environmentObject(TaskStore())
}
