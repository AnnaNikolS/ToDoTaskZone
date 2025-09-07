//
//  AddTaskView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 29.07.2025.
//

import SwiftUI

struct AddTaskView: View {
    // MARK: - Properties
    @Environment(\.managedObjectContext) private var context
    @EnvironmentObject var tasksViewModel: TasksViewModel
    @Environment(\.dismiss) private var dismiss
    
    @State private var title: String = ""
    @State private var details: String = ""
    @State private var date: Date = Date()
    @State private var priority: Priority = .high
    @State private var category: Category = .notSelected
    
    // MARK: - Body
    var body: some View {
        NavigationStack {
            Form {
                Section("Title & Details") {
                    TextField("Title", text: $title)
                    TextEditor(text: $details)
                        .frame(height: 80)
                }
                Section("Date") {
                    DatePicker("Date", selection: $date, displayedComponents: .date)
                }
                Section("Priority & Category") {
                    Picker("Priority", selection: $priority) {
                        ForEach(Priority.allCases) { p in
                            Text(p.localizedName).tag(p)
                        }
                    }
                    HStack {
                        Text("Category")
                        Spacer()
                        Menu {
                            ForEach(Category.allCases) { c in
                                Button {
                                    category = c
                                } label: {
                                    Label(c.localizedName, systemImage: c.iconName)
                                        .foregroundColor(c.color)
                                }
                            }
                        } label: {
                            HStack(spacing: 6) {
                                Image(systemName: category.iconName)
                                Text(category.localizedName)
                            }
                            .foregroundColor(category.color)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 8)
                            .background(category.color.opacity(0.1))
                            .cornerRadius(8)
                            .frame(height: 36)
                        }
                    }
                }
            }
            .navigationTitle("Add Task")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveTask()
                    }
                    .disabled(title.isEmpty && details.isEmpty)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", role: .cancel) {
                        dismiss()
                    }
                    .foregroundStyle(.red)
                    .bold()
                }
            }
        }
    }
    
    // MARK: - Private Methods
    private func saveTask() {
        tasksViewModel.addTask(
            title: title,
            details: details,
            date: date,
            priority: priority,
            category: category
        )
        dismiss()
    }
}

#Preview {
    AddTaskView()
}
