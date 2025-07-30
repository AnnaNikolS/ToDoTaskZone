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
    @ObservedObject var calendarViewModel: CalendarGridViewModel
    @State private var showCompletedTasks = false
    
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
                        .onChange(of: tasksViewModel.showMiniCalendar) { _ in
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                                calendarViewModel.currentDate = Date()
                            }
                        }
                    SearchBar(text: $tasksViewModel.searchText)
                        .padding(.horizontal)
                    Picker("Task Type", selection: $showCompletedTasks) {
                        Text("Active").tag(false)
                        Text("Completed").tag(true)
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)
                    ForEach(Priority.allCases, id: \.self) { priority in
                        let sectionTasks = tasksForSelectedDate
                            .filter { $0.priority == priority && $0.completed == showCompletedTasks }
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
                        .frame(width: 27, height: 27)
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
                            .frame(width: 27, height: 27)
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
    
    private var dateToShow: Date {
        calendarViewModel.selectedDate ?? calendarViewModel.currentDate
    }
    
    private var tasksForSelectedDate: [TaskEntity] {
        tasksViewModel.filteredTasks().filter { task in
            if let date = task.date {
                return Calendar.current.isDate(date, inSameDayAs: dateToShow)
            }
            return false
        }
    }
}

#Preview {
    let vc = TasksViewModel()
    TasksView(
        calendarViewModel: CalendarGridViewModel(
            currentDate: Date(),
            tasks: []
        )
    )
    .environmentObject(vc)
    .environment(\.managedObjectContext,
                  PersistenceController.shared.container.viewContext)
}
