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
    @EnvironmentObject var languageManager: LanguageManager
    @ObservedObject var calendarViewModel: CalendarGridViewModel
    @State private var showCompletedTasks = false
    
    // MARK: - Body
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 16) {
                    calendarSection
                    searchBarSection
                    taskTypePicker
                    tasksSection
                }
                .padding(.bottom, 32)
            }
            .navigationTitle(Text("Tasks".localized))
            .id(languageManager.locale.identifier)
            .toolbar {
                calendarToggleButton
                addTaskButton
            }
        }
    }
    
    // MARK: - Subviews
    private var calendarSection: some View {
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
    }
    
    private var searchBarSection: some View {
        SearchBar(text: $tasksViewModel.searchText)
            .padding(.horizontal)
    }
    
    private var taskTypePicker: some View {
        Picker("Task Type", selection: $showCompletedTasks) {
            Text("Active").tag(false)
            Text("Completed").tag(true)
        }
        .pickerStyle(.segmented)
        .padding(.horizontal)
    }
    
    private var tasksSection: some View {
        ForEach(Priority.allCases, id: \.self) { priority in
            TaskSectionView(
                priority: priority,
                tasks: filteredTasks(for: priority),
                color: color(for: priority)
            )
        }
    }
    
    private var calendarToggleButton: some ToolbarContent {
        ToolbarItem(placement: .navigationBarTrailing) {
            Button {
                withAnimation {
                    tasksViewModel.showMiniCalendar.toggle()
                }
            } label: {
                Image(systemName: tasksViewModel.showMiniCalendar ? "chevron.down.circle.fill" : "chevron.up.circle.fill")
                    .resizable()
                    .frame(width: 27, height: 27)
                    .foregroundStyle(Color(UIColor.legendTextColor))
            }
        }
    }
    
    private var addTaskButton: some ToolbarContent {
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
                    .environment(\.managedObjectContext, tasksViewModel.context)
            }
        }
    }
    
    // MARK: - Helpers
    private func filteredTasks(for priority: Priority) -> [TaskEntity] {
        tasksViewModel.filteredTasks().filter { task in
            guard let taskDate = task.date else { return false }
            return task.priority == priority &&
            task.completed == showCompletedTasks &&
            Calendar.current.isDate(taskDate, inSameDayAs: dateToShow)
        }
    }
    
    private func color(for priority: Priority) -> Color {
        switch priority {
        case .high: return .pink
        case .core: return .purple
        case .quick: return .blue
        case .low: return .gray
        }
    }
    
    private var dateToShow: Date {
        calendarViewModel.selectedDate ?? calendarViewModel.currentDate
    }
}

// MARK: - Task Section View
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
                    .animation(.easeInOut, value: task.completed)
                }
            }
            .padding(.top, 8)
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
    .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
    .environmentObject(LanguageManager())
}
