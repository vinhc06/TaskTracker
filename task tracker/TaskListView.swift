//  TaskListView.swift
//  TaskTracker
//  Purpose: Main list of tasks with search, filters, quick toggle, and swipe to delete.

import SwiftUI

struct TaskListView: View {
    @EnvironmentObject private var store: TaskStore
    @State private var showAdd = false
    @State private var search = ""
    @State private var statusFilter: TaskStatus? = nil
    @State private var categoryFilter: TaskCategory? = nil

    // Derived tasks after search & filter
    var filtered: [TaskItem] {
        store.tasks.filter { item in
            (search.isEmpty || item.title.localizedCaseInsensitiveContains(search) ||
             (item.details ?? "").localizedCaseInsensitiveContains(search)) &&
            (statusFilter == nil || item.status == statusFilter) &&
            (categoryFilter == nil || item.category == categoryFilter)
        }
        .sorted { $0.dueDate < $1.dueDate }   // soonest first
    }

    var body: some View {
        List {
            if filtered.isEmpty {
                // Friendly empty state to guide the user
                ContentUnavailableView("No Tasks",
                    systemImage: "tray",
                    description: Text("Add a task with the + button.")
                )
            }
            ForEach(filtered) { task in
                NavigationLink {
                    AddEditTaskView(mode: .edit(task))
                } label: {
                    TaskRow(task: task)  // custom row
                }
                .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                    Button(role: .destructive) {
                        if let idx = store.tasks.firstIndex(of: task) {
                            store.tasks.remove(at: idx)   // remove task
                        }
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                }
                .swipeActions(edge: .leading) {
                    Button {
                        store.toggleCompletion(for: task) // quick toggle status
                    } label: {
                        Label(task.status == .complete ? "Mark Incomplete" : "Mark Complete",
                              systemImage: task.status == .complete ? "arrow.uturn.left" : "checkmark.circle")
                    }
                    .tint(.green)
                }
            }
        }
        .searchable(text: $search)    // search in title/details
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                // Filter menu for status and category
                Menu {
                    Picker("Status", selection: $statusFilter) {
                        Text("All").tag(TaskStatus?.none)
                        ForEach(TaskStatus.allCases) { s in
                            Text(s.rawValue).tag(TaskStatus?.some(s))
                        }
                    }
                    Picker("Category", selection: $categoryFilter) {
                        Text("All").tag(TaskCategory?.none)
                        ForEach(store.categories) { c in
                            Text(c.name).tag(TaskCategory?.some(c))
                        }
                    }
                    Button("Clear Filters", role: .cancel) {
                        statusFilter = nil
                        categoryFilter = nil
                    }
                } label: {
                    Label("Filters", systemImage: "line.3.horizontal.decrease.circle")
                }
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showAdd = true                      // open add sheet
                } label: {
                    Label("Add Task", systemImage: "plus.circle.fill")
                }
            }
        }
        .navigationTitle("Tasks")
        .sheet(isPresented: $showAdd) {
            NavigationStack {
                AddEditTaskView(mode: .add)            // add new task
            }
        }
    }
}

struct TaskRow: View {
    @EnvironmentObject private var store: TaskStore
    let task: TaskItem

    // Choose icon based on task status
    var statusIcon: String {
        switch task.status {
        case .notStarted: return "circle"
        case .inProgress: return "clock"
        case .complete:   return "checkmark.circle.fill"
        }
    }

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: statusIcon)
                .foregroundStyle(task.status == .complete ? .green : .secondary)
                .font(.title3)

            VStack(alignment: .leading, spacing: 4) {
                Text(task.title)
                    .font(.headline)
                    .strikethrough(task.status == .complete, color: .secondary) // strike when complete
                if let details = task.details, !details.isEmpty {
                    Text(details).font(.subheadline).foregroundStyle(.secondary).lineLimit(2)
                }

                HStack(spacing: 8) {
                    Label(Fmt.dueDate.string(from: task.dueDate), systemImage: "calendar")
                        .font(.caption).foregroundStyle(.secondary)
                    Text("•").foregroundStyle(.secondary)
                    Label(task.category.name, systemImage: "tag")
                        .font(.caption).foregroundStyle(.secondary)
                    Text("•").foregroundStyle(.secondary)
                    Label(Fmt.hrsMins(from: task.estimatedMinutes), systemImage: "hourglass")
                        .font(.caption).foregroundStyle(.secondary)
                }
            }

            Spacer()

            // Quick toggle button at row trailing
            Button {
                store.toggleCompletion(for: task)
            } label: {
                Image(systemName: task.status == .complete ? "checkmark.square.fill" : "square")
                    .font(.title3)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Toggle completion")
        }
        .padding(.vertical, 4)
    }
}
