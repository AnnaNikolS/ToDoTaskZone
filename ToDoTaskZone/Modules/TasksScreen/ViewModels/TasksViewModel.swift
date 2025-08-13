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
    @Published var selectedPeriod: Period = .week
    
    private var calendarViewModel: CalendarGridViewModel?
   
    // MARK: - Initializer
    init(container: NSPersistentContainer = PersistenceController.shared.container) {
        self.container = container
        self.context = container.viewContext
        fetchTasks()
        loadSelectedPeriod()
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
    
    // MARK: - Period Persistence
    func loadSelectedPeriod() {
        let request = NSFetchRequest<NSFetchRequestResult>(entityName: "Settings")
        do {
            if let settings = try context.fetch(request).first as? NSManagedObject,
               let periodStr = settings.value(forKey: "period") as? String {
                selectedPeriod = Period(rawValue: periodStr) ?? .week
            }
        } catch {
            print("Ошибка загрузки selectedPeriod: \(error)")
        }
    }
    
    func saveSelectedPeriod(_ period: Period) {
        let request = NSFetchRequest<NSFetchRequestResult>(entityName: "Settings")
        var settings: NSManagedObject
        if let existing = try? context.fetch(request).first as? NSManagedObject {
            settings = existing
        } else {
            guard let entity = NSEntityDescription.entity(forEntityName: "Settings", in: context) else { return }
            settings = NSManagedObject(entity: entity, insertInto: context)
        }
        settings.setValue(period.rawValue, forKey: "period")
        saveContext()
    }
    
    func chartData(for period: Period, startDate: Date) -> [BarChartData] {
            let calendar = Calendar.current
            var data: [BarChartData] = []
            
            switch period {
            case .week:
                let weekStart = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: startDate)) ?? startDate
                for i in 0..<7 {
                    let day = calendar.date(byAdding: .day, value: i, to: weekStart) ?? weekStart
                    let label = calendar.veryShortWeekdaySymbols[calendar.component(.weekday, from: day) - 1]
                    let count = tasks.filter {
                        $0.completed && calendar.isDate($0.date ?? Date.distantPast, inSameDayAs: day)
                    }.count
                    data.append(BarChartData(label: label, value: count, startDate: day, endDate: day))
                }
                
            case .month:
                let monthStart = calendar.date(from: calendar.dateComponents([.year, .month], from: startDate)) ?? startDate
                let monthEnd = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: monthStart) ?? monthStart
                var day = monthStart
                while day <= monthEnd {
                    let weekEnd = min(calendar.date(byAdding: .day, value: 6, to: day) ?? day, monthEnd)
                    let label = String(calendar.component(.day, from: day))
                    let count = tasks.filter {
                        guard let taskDate = $0.date else { return false }
                        return $0.completed && taskDate >= day && taskDate <= weekEnd
                    }.count
                    data.append(BarChartData(label: label, value: count, startDate: day, endDate: weekEnd))
                    day = calendar.date(byAdding: .day, value: 7, to: day) ?? day
                }
                
            case .year:
                let yearStart = calendar.date(from: calendar.dateComponents([.year], from: startDate)) ?? startDate
                for i in 0..<12 {
                    let monthStart = calendar.date(byAdding: .month, value: i, to: yearStart) ?? yearStart
                    let monthEnd = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: monthStart) ?? monthStart
                    let label = calendar.veryShortMonthSymbols[calendar.component(.month, from: monthStart) - 1]
                    let count = tasks.filter {
                        guard let taskDate = $0.date else { return false }
                        return $0.completed && taskDate >= monthStart && taskDate <= monthEnd
                    }.count
                    data.append(BarChartData(label: label, value: count, startDate: monthStart, endDate: monthEnd))
                }
            }
            
            return data
        }
}
