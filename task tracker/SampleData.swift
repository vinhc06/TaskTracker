//  SampleData.swift
//  TaskTracker
//  Sample default data for testing

import Foundation

enum SampleData {
    static let defaultCategories: [TaskCategory] = [
        .work, .school, .personal, .other
    ]
    
    static let tasks: [TaskItem] = [
        TaskItem(title: "Bio Homework 3",
                 details: "Lesson 1",
                 dueDate: Calendar.current.date(byAdding: .day, value: 2, to: .now)!,
                 category: .school,
                 estimatedMinutes: 120,
                 status: .notStarted),
        TaskItem(title: "Leg Day",
                 details: "Squats + lunges",
                 dueDate: Calendar.current.date(byAdding: .hour, value: 6, to: .now)!,
                 category: .personal,
                 estimatedMinutes: 67,
                 status: .complete)
    ]
}
