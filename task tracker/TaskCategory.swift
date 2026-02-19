//  TaskCategory.swift
//  TaskTracker
//  Category model (struct so users can add/remove categories dynamically).

import Foundation

struct TaskCategory: Identifiable, Codable, Hashable {
    let id: UUID
    var name: String

    init(id: UUID = UUID(), name: String) {
        self.id = id
        self.name = name
    }
}

extension TaskCategory {
    static let work    = TaskCategory(name: "Work")
    static let school  = TaskCategory(name: "School")
    static let personal = TaskCategory(name: "Personal")
    static let other   = TaskCategory(name: "Other")
}
