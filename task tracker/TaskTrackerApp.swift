//  TaskTrackerApp.swift
//  TaskTracker
//  Created by Vinh Chau
//  App entry point that injects the shared TaskStore into the environment.

import SwiftUI

@main
struct TaskTrackerApp: App {
    @StateObject private var store = TaskStore()  // shared data source

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)        // provide store to all views
                .tint(.blue)                     // color
        }
    }
}
