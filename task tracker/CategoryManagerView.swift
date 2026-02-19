//  CategoryManagerView.swift
//  TaskTracker
//  Create or delete categories that tasks can be assigned to.

import SwiftUI

struct CategoryManagerView: View {
    @EnvironmentObject private var store: TaskStore
    @State private var newCategoryName = ""

    var body: some View {
        List {
            Section("Add Category") {
                HStack {
                    TextField("Name (e.g., Fitness)", text: $newCategoryName) // enter new name
                    Button {
                        store.addCategory(named: newCategoryName)              // add to store
                        newCategoryName = ""
                    } label: {
                        Label("Add", systemImage: "plus.circle.fill")
                    }
                    .disabled(newCategoryName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }

            Section("Existing Categories") {
                ForEach(store.categories) { cat in
                    HStack {
                        Label(cat.name, systemImage: "tag")                    // show category
                        Spacer()
                        if cat.name != "Other" {
                            Button(role: .destructive) {
                                store.removeCategory(cat)                      // delete category
                            } label: {
                                Image(systemName: "trash")
                            }
                            .buttonStyle(.borderless)
                        }
                    }
                }
            }
        }
        .navigationTitle("Categories")
    }
}
