//
//  TaskRowViewModel.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 29.07.2025.
//

import Foundation

final class TaskRowViewModel: ObservableObject {
    // MARK: - Properties
    @Published var task: TaskEntity
    @Published var isCompleted: Bool
    @Published var showAlert = false
    
    private let tasksViewModel: TasksViewModel
    
    // MARK: - Initializer
    init(task: TaskEntity, tasksViewModel: TasksViewModel) {
        self.task = task
        self.isCompleted = task.completed
        self.tasksViewModel = tasksViewModel
    }
    
    // MARK: - Methods
    func completeTask() {
        isCompleted = true
        task.completed = true
        tasksViewModel.completeTask(task)
    }
    
    func confirmDelete() {
        tasksViewModel.deleteTask(task)
    }
}
