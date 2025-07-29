//
//  TaskRowView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 29.07.2025.
//

import SwiftUI

struct TaskRowView: View {
    // MARK: - Properties
    @ObservedObject var viewModel: TaskRowViewModel
    
    // MARK: - Body
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 8) {
                Text(viewModel.task.title ?? "No Title")
                    .font(.title2)
                    .padding(.vertical, -4)
                Text(viewModel.task.details ?? "No Details")
                    .foregroundStyle(.gray)
                    .padding(.vertical, -4)
                HStack(spacing: 4) {
                    Image(systemName: "book.fill")
                        .foregroundStyle(.blue)
                    Text(viewModel.task.category.rawValue)
                        .font(.subheadline)
                        .foregroundColor(.blue)
                }
                .padding(4)
                .background(.blue.opacity(0.1))
                .cornerRadius(4)
            }
            
            Spacer()
            
            if !viewModel.isCompleted {
                Button {
                    withAnimation {
                        viewModel.completeTask()
                    }
                } label: {
                    Image(systemName: "circle")
                        .font(.title2)
                }
            } else {
                Image(systemName: "checkmark.circle.fill")
                    .font(.title2)
                    .foregroundColor(.green)
            }
            
            Button(role: .destructive) {
                viewModel.showAlert = true
            } label: {
                Image(systemName: "trash")
                    .font(.title2)
            }
            .alert("Delete Task?",
                   isPresented: $viewModel.showAlert) {
                Button("Delete", role: .destructive) {
                    viewModel.confirmDelete()
                }
                Button("Cancel", role: .cancel) { }
            }
        }
        .padding(12)
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(12)
    }
}

#Preview {
    let container = PersistenceController.preview.container
    let context = container.viewContext
    
    let sampleTask = TaskEntity(context: context)
    sampleTask.id = UUID()
    sampleTask.title = "Preview Task"
    sampleTask.details = "This is a task used in preview"
    sampleTask.date = Date()
    sampleTask.priority = .high
    sampleTask.category = .education
    sampleTask.completed = false
    
    let viewModel = TaskRowViewModel(
        task: sampleTask,
        tasksViewModel: TasksViewModel(container: container)
    )
    
    return TaskRowView(viewModel: viewModel)
        .padding()
}
