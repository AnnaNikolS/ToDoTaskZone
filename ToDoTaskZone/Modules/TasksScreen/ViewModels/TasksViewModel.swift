//
//  TasksViewModel.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 28.07.2025.
//

import SwiftUI
import CoreData

final class TasksViewModel: ObservableObject {
    // MARK: - Core Data
    let container: NSPersistentContainer
    @Published var context: NSManagedObjectContext
    
    // MARK: - Published Properties
    @Published var tasks: [TaskEntity] = [] {
        didSet { updateCalendarTasks() }
    }
    @Published var isAddTaskVisible = false
    @Published var searchText = ""
    @Published var currentDate = Date()
    @Published var showMiniCalendar: Bool = true
    @Published var selectedDate: Date = Date()
    
    private var calendarViewModel: CalendarGridViewModel?
   
    // MARK: - Initializer
    init(container: NSPersistentContainer = PersistenceController.shared.container) {
        self.container = container
        self.context = container.viewContext
        fetchTasks()
    }
    
    // MARK: - Fetch
    func fetchTasks() {
        let request: NSFetchRequest<TaskEntity> = TaskEntity.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \TaskEntity.date, ascending: true)]
        
        do {
            tasks = try context.fetch(request)
        } catch {
            print("Ошибка при загрузке из Core Data: \(error)")
        }
    }
    
    // MARK: - Create
    func addTask(title: String, details: String, date: Date, priority: Priority, category: Category) {
        let newTask = TaskEntity(context: context)
        newTask.id = UUID()
        newTask.title = title
        newTask.details = details
        newTask.date = date
        newTask.completed = false
        newTask.priority = priority
        newTask.category = category
        
        saveContext()
        fetchTasks()
    }
    
    // MARK: - Update
    func completeTask(_ task: TaskEntity) {
        task.completed = true
        saveContext()
        fetchTasks()
    }
    
    func updateTask(_ task: TaskEntity) {
        saveContext()
        fetchTasks()
    }
    
    // MARK: - Delete
    func deleteTask(_ task: TaskEntity) {
        context.delete(task)
        saveContext()
        fetchTasks()
    }
    
    // MARK: - Save
    private func saveContext() {
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("Ошибка сохранения контекста: \(error)")
            }
        }
    }
    
    // MARK: - Calendar Binding
    func setCalendarViewModel(_ viewModel: CalendarGridViewModel) {
        calendarViewModel = viewModel
        updateCalendarTasks()
    }
    
    private func updateCalendarTasks() {
        calendarViewModel?.tasks = tasks
    }
    
    // MARK: - UI Helpers (для CalendarView)
    var dayMonthFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMMM yyyy"
        return formatter
    }
    
    var endRadius: CGFloat {
        showMiniCalendar ? 350 : 500
    }
    
    var startRadius: CGFloat {
        showMiniCalendar ? 40 : 100
    }
    
    // MARK: - Filtering & Search
    func filteredTasks() -> [TaskEntity] {
        if searchText.isEmpty {
            return tasks
        } else {
            return tasks.filter {
                ($0.title ?? "").lowercased().contains(searchText.lowercased())
            }
        }
    }
    
    func tasksForDate(_ date: Date) -> [TaskEntity] {
        tasks.filter { Calendar.current.isDate($0.date ?? Date(), inSameDayAs: date) }
    }
    
    func tasksForSelectedDate() -> [TaskEntity] {
        tasksForDate(selectedDate)
    }
    
    func completedTasksForToday() -> Double {
        let todayTasks = tasksForDate(Date())
        let completedCount = todayTasks.filter { $0.completed }.count
        return todayTasks.isEmpty ? 0 : Double(completedCount) / Double(todayTasks.count)
    }
    
    // MARK: - Priority Sections
    func highPriorityTasks() -> [TaskEntity] {
        filteredTasks().filter { $0.priority == .high && !$0.completed }
    }
    func corePriorityTasks() -> [TaskEntity] {
        filteredTasks().filter { $0.priority == .core && !$0.completed }
    }
    func quickPriorityTasks() -> [TaskEntity] {
        filteredTasks().filter { $0.priority == .quick && !$0.completed }
    }
    func lowPriorityTasks() -> [TaskEntity] {
        filteredTasks().filter { $0.priority == .low && !$0.completed }
    }
    
    // MARK: - Analytics
    func completedTasksCount(in period: Period) -> Int {
        let calendar = Calendar.current
        let now = Date()
        
        var startDate: Date?
        var endDate: Date?
        
        switch period {
        case .week:
            if let weekStart = calendar.dateInterval(of: .weekOfYear, for: now)?.start {
                startDate = weekStart
                endDate = calendar.date(byAdding: .day, value: 7, to: weekStart)?.addingTimeInterval(-1)
            }
            
        case .month:
            if let monthStart = calendar.dateInterval(of: .month, for: now)?.start {
                startDate = monthStart
                endDate = calendar.date(byAdding: .month, value: 1, to: monthStart)?.addingTimeInterval(-1)
            }
            
        case .year:
            if let yearStart = calendar.dateInterval(of: .year, for: now)?.start {
                startDate = yearStart
                endDate = calendar.date(byAdding: .year, value: 1, to: yearStart)?.addingTimeInterval(-1)
            }
        }
        
        guard let from = startDate, let to = endDate else { return 0 }

        let filteredTasks = tasks.filter {
            $0.completed &&
            ($0.date ?? Date()) >= from &&
            ($0.date ?? Date()) <= to
        }

        return filteredTasks.count
    }
    
    func totalTasksCount(in period: Period) -> Int {
        let calendar = Calendar.current
        let now = Date()
        
        var startDate: Date?
        var endDate: Date?
        
        switch period {
        case .week:
            if let weekStart = calendar.dateInterval(of: .weekOfYear, for: now)?.start {
                startDate = weekStart
                endDate = calendar.date(byAdding: .day, value: 7, to: weekStart)?.addingTimeInterval(-1)
            }
            
        case .month:
            if let monthStart = calendar.dateInterval(of: .month, for: now)?.start {
                startDate = monthStart
                endDate = calendar.date(byAdding: .month, value: 1, to: monthStart)?.addingTimeInterval(-1)
            }
            
        case .year:
            if let yearStart = calendar.dateInterval(of: .year, for: now)?.start {
                startDate = yearStart
                endDate = calendar.date(byAdding: .year, value: 1, to: yearStart)?.addingTimeInterval(-1)
            }
        }
        
        guard let from = startDate, let to = endDate else { return 0 }
        
        let filteredTasks = tasks.filter {
            guard let taskDate = $0.date else { return false }
            return taskDate >= from && taskDate <= to
        }
        
        return filteredTasks.count
    }
}
