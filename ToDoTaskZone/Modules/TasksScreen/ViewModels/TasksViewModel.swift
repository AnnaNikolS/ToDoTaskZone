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
    
    // MARK: - Private Properties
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
    
    func missedTasksCount(in period: Period) -> Int {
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
        
        let filteredTasks = tasks.filter { task in
            guard let taskDate = task.date else { return false }
            let taskEndOfDay = calendar.date(bySettingHour: 23, minute: 59, second: 59, of: taskDate)!
            let isMissed = now > taskEndOfDay && !task.completed
            return taskDate >= from && taskDate <= to && isMissed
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
    
    func currentStreak() -> Int {
        let calendar = Calendar.current
        let now = Date()
        let sortedTasks = tasks.sorted { ($0.date ?? Date()) > ($1.date ?? Date()) }
        
        var streak = 0
        var currentDate = calendar.date(byAdding: .day, value: -1, to: calendar.startOfDay(for: now))
        
        let maxDays = 365
        var daysChecked = 0
        
        while let date = currentDate, daysChecked < maxDays {
            let hasCompleted = sortedTasks.contains { task in
                guard let taskDate = task.date else { return false }
                return task.completed && calendar.isDate(taskDate, inSameDayAs: date)
            }
            
            if hasCompleted {
                streak += 1
            } else {
                break
            }
            
            currentDate = calendar.date(byAdding: .day, value: -1, to: date)
            daysChecked += 1
        }
        return streak
    }
   
    func motivationPhrase() -> String {
        let streak = currentStreak()
        
        switch streak {
        case 0:
            return "Let's get started! You can do more today!"
        case 1...2:
            return "Good start! Keep the streak going! \(streak)-day streak!"
        case 3...4:
            return "Nice streak! \(streak) days—don’t break it!"
        case 5...:
            return "Amazing! You're on fire! \(streak)-day streak!"
        default:
            return "Let's get started! You can do more today!"
        }
    }
    
    func chartData(for period: Period, startDate: Date) -> [BarChartData] {
        let calendar = Calendar.current
        var data: [BarChartData] = []
        
        switch period {
        case .week:
            guard let weekStart = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: startDate)) else {
                return []
            }
            
            for i in 0..<7 {
                if let day = calendar.date(byAdding: .day, value: i, to: weekStart) {
                    let completedCount = tasks.filter {
                        guard let taskDate = $0.date else { return false }
                        return $0.completed && calendar.isDate(taskDate, inSameDayAs: day)
                    }.count
                    
                    data.append(BarChartData(
                        date: day,
                        value: completedCount,
                        startDate: day,
                        endDate: day
                    ))
                }
            }
            
        case .month:
            guard let monthStart = calendar.date(from: calendar.dateComponents([.year, .month], from: startDate)),
                  let daysRange = calendar.range(of: .day, in: .month, for: monthStart) else {
                return []
            }
            
            for dayNumber in daysRange {
                if let day = calendar.date(byAdding: .day, value: dayNumber - 1, to: monthStart) {
                    let completedCount = tasks.filter {
                        guard let taskDate = $0.date else { return false }
                        return $0.completed && calendar.isDate(taskDate, inSameDayAs: day)
                    }.count
                    
                    data.append(BarChartData(
                        date: day,
                        value: completedCount,
                        startDate: day,
                        endDate: day
                    ))
                }
            }
            
        case .year:
            guard let yearStart = calendar.date(from: calendar.dateComponents([.year], from: startDate)) else {
                return []
            }
            
            for monthOffset in 0..<12 {
                if let monthStart = calendar.date(byAdding: .month, value: monthOffset, to: yearStart),
                   let monthEnd = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: monthStart) {
                    
                    let completedCount = tasks.filter {
                        guard let taskDate = $0.date else { return false }
                        return $0.completed && (taskDate >= monthStart && taskDate <= monthEnd)
                    }.count
                    
                    data.append(BarChartData(
                        date: monthStart,
                        value: completedCount,
                        startDate: monthStart,
                        endDate: monthEnd
                    ))
                }
            }
        }
        
        if data.isEmpty {
            data.append(BarChartData(date: startDate, value: 0, startDate: startDate, endDate: startDate))
        }
        return data
    }
    
    func chartDataMissed(for period: Period, startDate: Date) -> [BarChartData] {
        let calendar = Calendar.current
        var data: [BarChartData] = []
        let now = Date()
        
        switch period {
        case .week:
            guard let weekStart = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: startDate)) else {
                return []
            }
            
            for i in 0..<7 {
                if let day = calendar.date(byAdding: .day, value: i, to: weekStart) {
                    let missedCount = tasks.filter {
                        guard let taskDate = $0.date else { return false }
                        let taskEndOfDay = calendar.date(bySettingHour: 23, minute: 59, second: 59, of: taskDate)!
                        let isMissed = now > taskEndOfDay && !$0.completed
                        return calendar.isDate(taskDate, inSameDayAs: day) && isMissed
                    }.count
                    
                    data.append(BarChartData(
                        date: day,
                        value: missedCount,
                        startDate: day,
                        endDate: day
                    ))
                }
            }
            
        case .month:
            guard let monthStart = calendar.date(from: calendar.dateComponents([.year, .month], from: startDate)),
                  let daysRange = calendar.range(of: .day, in: .month, for: monthStart) else {
                return []
            }
            
            for dayNumber in daysRange {
                if let day = calendar.date(byAdding: .day, value: dayNumber - 1, to: monthStart) {
                    let missedCount = tasks.filter {
                        guard let taskDate = $0.date else { return false }
                        let taskEndOfDay = calendar.date(bySettingHour: 23, minute: 59, second: 59, of: taskDate)!
                        let isMissed = now > taskEndOfDay && !$0.completed
                        return calendar.isDate(taskDate, inSameDayAs: day) && isMissed
                    }.count
                    
                    data.append(BarChartData(
                        date: day,
                        value: missedCount,
                        startDate: day,
                        endDate: day
                    ))
                }
            }
            
        case .year:
            guard let yearStart = calendar.date(from: calendar.dateComponents([.year], from: startDate)) else {
                return []
            }
            
            for monthOffset in 0..<12 {
                if let monthStart = calendar.date(byAdding: .month, value: monthOffset, to: yearStart),
                   let monthEnd = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: monthStart) {
                    
                    let missedCount = tasks.filter {
                        guard let taskDate = $0.date else { return false }
                        let taskEndOfDay = calendar.date(bySettingHour: 23, minute: 59, second: 59, of: taskDate)!
                        let isMissed = now > taskEndOfDay && !$0.completed
                        return taskDate >= monthStart && taskDate <= monthEnd && isMissed
                    }.count
                    
                    data.append(BarChartData(
                        date: monthStart,
                        value: missedCount,
                        startDate: monthStart,
                        endDate: monthEnd
                    ))
                }
            }
        }
        
        if data.isEmpty {
            data.append(BarChartData(date: startDate, value: 0, startDate: startDate, endDate: startDate))
        }
        return data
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
}

extension TasksViewModel {
    func completedTasksByCategory(in period: Period) -> [Category: Int] {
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
        
        guard let from = startDate, let to = endDate else { return [:] }
        
        var counts: [Category: Int] = [:]
        Category.allCases.forEach { category in
            counts[category] = tasks.filter {
                guard let taskDate = $0.date else { return false }
                return $0.completed && taskDate >= from && taskDate <= to && $0.category == category
            }.count
        }
        
        return counts
    }
    
    func missedTasksByCategory(in period: Period) -> [Category: Int] {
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
        
        guard let from = startDate, let to = endDate else { return [:] }
        
        var counts: [Category: Int] = [:]
        Category.allCases.forEach { category in
            counts[category] = tasks.filter {
                guard let taskDate = $0.date else { return false }
                let taskEndOfDay = calendar.date(bySettingHour: 23, minute: 59, second: 59, of: taskDate)!
                let isMissed = now > taskEndOfDay && !$0.completed
                return taskDate >= from && taskDate <= to && isMissed && $0.category == category
            }.count
        }
        
        return counts
    }
}

extension TasksViewModel {
    func mostActiveCategory(in period: Period) -> Category? {
        let calendar = Calendar.current
        var startDate: Date?
        var endDate: Date?
        
        switch period {
        case .week:
            startDate = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: Date()))
            endDate = calendar.date(byAdding: .day, value: 6, to: startDate ?? Date())
            endDate = calendar.date(bySettingHour: 23, minute: 59, second: 59, of: endDate ?? Date())
        case .month:
            startDate = calendar.date(from: calendar.dateComponents([.year, .month], from: Date()))
            endDate = calendar.date(byAdding: .month, value: 1, to: startDate ?? Date())?.addingTimeInterval(-1)
        case .year:
            startDate = calendar.date(from: calendar.dateComponents([.year], from: Date()))
            endDate = calendar.date(byAdding: .year, value: 1, to: startDate ?? Date())?.addingTimeInterval(-1)
        }
        
        guard let from = startDate, let to = endDate else { return nil }
        
        let completedTasks = tasks.filter { task in
            guard let taskDate = task.date else { return false }
            return task.completed && taskDate >= from && taskDate <= to
        }
        
        if completedTasks.isEmpty {
            return nil
        }
        
        let categoryCounts = Dictionary(grouping: completedTasks, by: { $0.category })
            .mapValues { $0.count }
        
        let sortedCategories = categoryCounts.sorted {
            if $0.value == $1.value {
                return $0.key.rawValue < $1.key.rawValue
            }
            return $0.value > $1.value
        }
        
        return sortedCategories.first?.key
    }
    
    func hasTasks(in period: Period) -> Bool {
        let calendar = Calendar.current
        var startDate: Date?
        var endDate: Date?
        
        switch period {
        case .week:
            startDate = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: Date()))
            endDate = calendar.date(byAdding: .day, value: 6, to: startDate ?? Date())
            endDate = calendar.date(bySettingHour: 23, minute: 59, second: 59, of: endDate ?? Date())
        case .month:
            startDate = calendar.date(from: calendar.dateComponents([.year, .month], from: Date()))
            endDate = calendar.date(byAdding: .month, value: 1, to: startDate ?? Date())?.addingTimeInterval(-1)
        case .year:
            startDate = calendar.date(from: calendar.dateComponents([.year], from: Date()))
            endDate = calendar.date(byAdding: .year, value: 1, to: startDate ?? Date())?.addingTimeInterval(-1)
        }
        
        guard let from = startDate, let to = endDate else { return false }
        
        return tasks.contains { task in
            guard let taskDate = task.date else { return false }
            return taskDate >= from && taskDate <= to
        }
    }
}
