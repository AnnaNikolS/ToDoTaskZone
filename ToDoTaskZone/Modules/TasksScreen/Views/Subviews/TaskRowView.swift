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
    
    @State private var isDisappearing = false
    @State private var showCheckmark = false
    
    // MARK: - Body
    var body: some View {
        HStack {
            let category = viewModel.task.category
            VStack(alignment: .leading, spacing: 8) {
                // TODO: с локалью разобраться
                Text(viewModel.task.title?.isEmpty == false ? viewModel.task.title! : String(localized: "no_title"))
                    .font(.title2)
                    .padding(.vertical, -4)
                Text(viewModel.task.details?.isEmpty == false ? viewModel.task.details! : String(localized: "no_details"))
                    .foregroundStyle(.gray)
                    .padding(.vertical, -4)
                HStack(spacing: 4) {
                    Image(systemName: category.iconName)
                        .foregroundStyle(category.color)
                    Text(category.localizedName)
                        .font(.subheadline)
                        .foregroundColor(category.color)
                }
                .padding(4)
                .background(category.color.opacity(0.1))
                .cornerRadius(4)
            }
            Spacer()
            if !viewModel.isCompleted && !showCheckmark {
                Button {
                    withAnimation(.spring(response: 0.4)) {
                        showCheckmark = true
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                        withAnimation(.easeInOut(duration: 0.5)) {
                            isDisappearing = true
                        }
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.75) {
                        withAnimation {
                            viewModel.completeTask()
                        }
                    }
                } label: {
                    Image(systemName: "checkmark.circle")
                        .font(.title)
                        .foregroundColor(.gray)
                }
            } else {
                Image(systemName: "checkmark.circle.fill")
                    .font(.title)
                    .foregroundColor(.green)
                    .transition(.scale)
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
        .opacity(isDisappearing ? 0 : 1)
        .scaleEffect(isDisappearing ? 0.95 : 1)
        .animation(.easeInOut(duration: 0.5), value: isDisappearing)
        .transition(.asymmetric(insertion: .opacity.combined(with: .scale),
                                removal: .opacity.combined(with: .scale)))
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
