//  TaskItem.swift
//  TaskTracker
//  Task model w/ respective values

import Foundation

enum TaskStatus: String, CaseIterable, Identifiable, Codable {
    case notStarted = "Not Started"
    case inProgress = "In Progress"
    case complete   = "Complete"

    var id: String { rawValue }
}

struct TaskItem: Identifiable, Codable, Equatable {
    // fields
    let id: UUID
    var title: String
    var details: String?
    var dueDate: Date
    var category: TaskCategory
    var estimatedMinutes: Int
    var status: TaskStatus

    init(
        id: UUID = UUID(),
        title: String,
        details: String? = nil,
        dueDate: Date = .now,
        category: TaskCategory = .personal,
        estimatedMinutes: Int = 30,
        status: TaskStatus = .notStarted
    ) {
        self.id = id
        self.title = title
        self.details = details
        self.dueDate = dueDate
        self.category = category
        self.estimatedMinutes = max(0, estimatedMinutes)
        self.status = status
    }
}
