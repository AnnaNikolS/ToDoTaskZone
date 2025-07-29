//
//  TasksView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 28.07.2025.
//

import SwiftUI

struct TasksView: View {
    // MARK: - Properties
    @EnvironmentObject var tasksViewModel: TasksViewModel
    @StateObject private var calendarViewModel = CalendarGridViewModel(currentDate: Date(), tasks: [])
    
    // MARK: - Body
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 16) {
                    CalendarView(calendarViewModel: calendarViewModel)
                        .environmentObject(tasksViewModel)
                        .onAppear {
                            calendarViewModel.tasks = tasksViewModel.tasks
                        }
                        .onChange(of: tasksViewModel.tasks) { newTasks in
                            calendarViewModel.tasks = newTasks
                        }
                    
                    SearchBar(text: $tasksViewModel.searchText)
                        .padding(.horizontal)
                    
                    ForEach(Priority.allCases, id: \.self) { priority in
                        let sectionTasks = tasksViewModel.filteredTasks()
                            .filter { $0.priority == priority }
                        if !sectionTasks.isEmpty {
                            taskSectionView(
                                title: priority.rawValue.uppercased(),
                                tasks: sectionTasks,
                                color: color(for: priority)
                            )
                        }
                    }
                }
                .padding(.bottom, 32)
            }
            .navigationTitle("Tasks")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        withAnimation {
                            tasksViewModel.showMiniCalendar.toggle()
                        }
                    } label: {
                        Image(systemName: tasksViewModel.showMiniCalendar
                              ? "chevron.down.circle.fill"
                              : "chevron.up.circle.fill")
                        .resizable()
                        .frame(width: 24, height: 24)
                        .foregroundStyle(Color(UIColor.legendTextColor))
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        tasksViewModel.isAddTaskVisible.toggle()
                        tasksViewModel.searchText = ""
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .resizable()
                            .frame(width: 24, height: 24)
                    }
                    .sheet(isPresented: $tasksViewModel.isAddTaskVisible) {
                        AddTaskView()
                            .environmentObject(tasksViewModel)
                            .environment(\.managedObjectContext,
                                          tasksViewModel.context)
                    }
                }
            }
        }
    }
    
    // MARK: - View Builders
    @ViewBuilder
    private func taskSectionView(
        title: String,
        tasks: [TaskEntity],
        color: Color
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(color)
                .padding(.horizontal, 28)
            
            ForEach(tasks, id: \.id) { task in
                TaskRowView(
                    viewModel: TaskRowViewModel(task: task,
                                                tasksViewModel: tasksViewModel)
                )
                .padding(.horizontal)
                .animation(.easeInOut, value: task.completed)
            }
        }
        .padding(.top, 8)
    }
    
    // MARK: - Helpers
    private func color(for priority: Priority) -> Color {
        switch priority {
        case .high:  return .pink
        case .core:  return .purple
        case .quick: return .blue
        case .low:   return .gray
        }
    }
}

#Preview {
    let vc = TasksViewModel()
    TasksView()
        .environmentObject(vc)
        .environment(\.managedObjectContext,
                      PersistenceController.shared.container.viewContext)
}
