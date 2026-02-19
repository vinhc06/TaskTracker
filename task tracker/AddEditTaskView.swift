//  AddEditTaskView.swift
//  TaskTracker
//  Form for adding or editing a task w/ its fields

import SwiftUI

struct AddEditTaskView: View {
    enum Mode { case add, edit(TaskItem) }

    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: TaskStore

    // Form state
    @State private var title = ""
    @State private var details = ""
    @State private var dueDate = Date()
    @State private var category: TaskCategory = .personal
    @State private var estimatedMinutes = 30
    @State private var status: TaskStatus = .notStarted

    let mode: Mode

    init(mode: Mode) { self.mode = mode }

    // Disable save when title is empty
    var isSaveDisabled: Bool { title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }

    var body: some View {
        Form {
            Section("Basics") {
                TextField("Title", text: $title)                          // task title
                TextField("Description (optional)", text: $details, axis: .vertical)
                    .lineLimit(1...4)
                DatePicker("Due Date", selection: $dueDate, displayedComponents: [.date, .hourAndMinute])
                Picker("Category", selection: $category) {
                    ForEach(store.categories) { cat in
                        Text(cat.name).tag(cat)
                    }
                }
                Picker("Status", selection: $status) {
                    ForEach(TaskStatus.allCases) { s in
                        Text(s.rawValue).tag(s)
                    }
                }
            }

            Section("Estimate") {
                Stepper(value: $estimatedMinutes, in: 5...24*60, step: 5) {
                    Text("Estimated Time: \(Fmt.hrsMins(from: estimatedMinutes))")
                }
            }
        }
        .navigationTitle(modeTitle)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { dismiss() }                             // dismiss without save
            }
            ToolbarItem(placement: .confirmationAction) {
                Button(modeButtonTitle) { save() }                         // save changes
                    .disabled(isSaveDisabled)
            }
        }
        .onAppear { loadIfEditing() }                                      // preload when editing
    }

    //helper methods
    private var modeTitle: String {
        switch mode { case .add: return "Add Task"; case .edit: return "Edit Task" }
    }

    private var modeButtonTitle: String {
        switch mode { case .add: return "Add"; case .edit: return "Save" }
    }

    private func loadIfEditing() {
        if case let .edit(task) = mode {
            title = task.title
            details = task.details ?? ""
            dueDate = task.dueDate
            category = task.category
            estimatedMinutes = task.estimatedMinutes
            status = task.status
        }
    }

    private func save() {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        switch mode {
        case .add:
            let new = TaskItem(
                title: trimmed,
                details: details.isEmpty ? nil : details,
                dueDate: dueDate,
                category: category,
                estimatedMinutes: estimatedMinutes,
                status: status
            )
            store.add(new)
        case .edit(let old):
            var edited = old
            edited.title = trimmed
            edited.details = details.isEmpty ? nil : details
            edited.dueDate = dueDate
            edited.category = category
            edited.estimatedMinutes = estimatedMinutes
            edited.status = status
            store.update(edited)
        }
        dismiss()
    }
}
