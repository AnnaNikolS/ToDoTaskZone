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
    @State private var isDeleting = false
    
    // MARK: - Body
    var body: some View {
        HStack {
            let category = viewModel.task.category
            VStack(alignment: .leading, spacing: 8) {
                Text(viewModel.task.title?.isEmpty == false ? viewModel.task.title! : "no_title".localized)
                    .font(.title2)
                    .padding(.vertical, -4)
                Text(viewModel.task.details?.isEmpty == false ? viewModel.task.details! : "no_details".localized)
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
                    withAnimation(.spring(response: 0.5)) {
                        showCheckmark = true
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            isDisappearing = true
                        }
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                        withAnimation(.bouncy(duration: 0.3)) {
                            viewModel.completeTaskWithAnimation()
                        }
                    }
                } label: {
                    Image(systemName: "checkmark.seal")
                        .font(.system(size: 24))
                        .foregroundColor(.gray)
                }
            } else {
                Image(systemName: "checkmark.seal.fill")
                    .font(.system(size: 24))
                    .foregroundColor(.green)
                    .transition(.scale)
            }
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(UIColor.secondarySystemBackground).opacity(0.65))
        )
        .opacity(isDisappearing || isDeleting ? 0 : 1)
        .scaleEffect(isDisappearing || isDeleting ? 0.95 : 1)
        .contextMenu {
            Button("Edit".localized) {
                // TODO: Логика редактирования
            }
            Button("Delete".localized, role: .destructive) {
                withAnimation(.spring(response: 0.5)) {
                    isDeleting = true
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    withAnimation(.bouncy(duration: 0.3)) {
                        viewModel.confirmDelete()
                    }
                }
            }
        }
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
