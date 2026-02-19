//  CompletedTasksView.swift
//  TaskTracker
//  Tab listing only completed tasks.

import SwiftUI

struct CompletedTasksView: View {
    @EnvironmentObject private var store: TaskStore

    var completed: [TaskItem] {
        store.tasks
            .filter { $0.status == .complete }           // completed only
            .sorted { $0.dueDate < $1.dueDate }
    }

    var body: some View {
        List {
            ForEach(completed) { task in
                TaskRow(task: task)
            }
        }
        .navigationTitle("Completed")
    }
}
