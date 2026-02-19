//  TaskStore.swift
//  TaskTracker
//  Observable store for in-memory tasks and categories (no persistence yet).

import Foundation
import SwiftUI
import Combine

@MainActor
final class TaskStore: ObservableObject {
    @Published var tasks: [TaskItem] = SampleData.tasks
    @Published var categories: [TaskCategory] = SampleData.defaultCategories

    func add(_ item: TaskItem) { tasks.append(item) }                              // create
    func update(_ item: TaskItem) {                                                // update
        guard let idx = tasks.firstIndex(where: { $0.id == item.id }) else { return }
        tasks[idx] = item
    }
    func delete(at offsets: IndexSet) { tasks.remove(atOffsets: offsets) }          // delete

    func toggleCompletion(for item: TaskItem) {                                     // toggle
        guard let idx = tasks.firstIndex(of: item) else { return }
        tasks[idx].status = (item.status == .complete) ? .notStarted : .complete
    }

    func addCategory(named name: String) {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        if !categories.map({ $0.name.lowercased() }).contains(trimmed.lowercased()) {
            categories.append(TaskCategory(name: trimmed))                           // add custom category
        }
    }

    func removeCategory(_ category: TaskCategory) {
        // Reassign any tasks using that category to "Other" to avoid orphans
        for i in tasks.indices where tasks[i].category == category {
            tasks[i].category = .other
        }
        // Protect the built-in "Other" from deletion
        if let idx = categories.firstIndex(of: category),
           category.name != "Other" {
            categories.remove(at: idx)
        }
    }

    func totalMinutesByCategory() -> [(TaskCategory, Int)] {
        let grouped = Dictionary(grouping: tasks, by: { $0.category })
        return grouped
            .map { ($0.key, $0.value.reduce(0) { $0 + $1.estimatedMinutes }) }
            .sorted { $0.0.name.localizedCaseInsensitiveCompare($1.0.name) == .orderedAscending }
    }
}
