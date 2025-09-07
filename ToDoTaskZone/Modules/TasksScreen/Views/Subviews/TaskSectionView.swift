//
//  TaskSectionView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 08.09.2025.
//

import SwiftUI

struct TaskSectionView: View {
    let priority: Priority
    let tasks: [TaskEntity]
    let color: Color
    @EnvironmentObject var tasksViewModel: TasksViewModel
    
    var body: some View {
        if !tasks.isEmpty {
            VStack(alignment: .leading, spacing: 8) {
                Text(priority.localizedName)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(color)
                    .textCase(.uppercase)
                    .padding(.horizontal, 28)
                ForEach(tasks, id: \.id) { task in
                    TaskRowView(
                        viewModel: TaskRowViewModel(task: task, tasksViewModel: tasksViewModel)
                    )
                    .padding(.horizontal)
                }
            }
            .padding(.top, 8)
        }
    }
}
