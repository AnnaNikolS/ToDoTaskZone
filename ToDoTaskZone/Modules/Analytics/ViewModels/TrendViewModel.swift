//
//  TrendViewModel.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 20.08.2025.
//

import Foundation

final class TrendViewModel: ObservableObject {
    // MARK: - Properties
    @Published var completionDifference: Int = 0
    @Published var missedDifference: Int = 0
    @Published var hasTrendData: [String: Bool] = [:]
    private var tasks: [TaskEntity] = []
    private var calendar = Calendar.current
    private var cachedPeriodData: [String: (completed: Int, missed: Int, total: Int)] = [:]
    
    // MARK: - Methods
    func updateTrends(with tasks: [TaskEntity], for period: Period, startDate: Date) {
        if self.tasks != tasks {
            cachedPeriodData.removeAll()
            self.tasks = tasks
        }
        
        let currentKey = periodKey(period: period, date: startDate)
        let prevKey = periodKey(period: period, date: previousPeriodStart(for: period, startDate: startDate))
        
        let currentData = calculatePeriodData(for: period, startDate: startDate, key: currentKey)
        let prevData = calculatePeriodData(for: period, startDate: previousPeriodStart(for: period, startDate: startDate), key: prevKey)
        
        cachedPeriodData[currentKey] = currentData
        cachedPeriodData[prevKey] = prevData
        
        completionDifference = currentData.completed - prevData.completed
        missedDifference = currentData.missed - prevData.missed
        hasTrendData[currentKey] = currentData.total > 0 && prevData.total > 0
    }
    
    func periodKey(period: Period, date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = period == .week ? "yyyy-ww" : period == .month ? "yyyy-MM" : "yyyy"
        return "\(period.rawValue)-\(formatter.string(from: date))"
    }
    
    func calculatePeriodData(for period: Period, startDate: Date, key: String) -> (completed: Int, missed: Int, total: Int) {
        if let cached = cachedPeriodData[key], cached.total > 0 {
            return cached
        }
        
        var startDateAdjusted: Date?
        var endDate: Date?
        
        switch period {
        case .week:
            startDateAdjusted = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: startDate))
            endDate = calendar.date(byAdding: .day, value: 6, to: startDateAdjusted ?? startDate)
            endDate = calendar.date(bySettingHour: 23, minute: 59, second: 59, of: endDate ?? startDate)
        case .month:
            startDateAdjusted = calendar.date(from: calendar.dateComponents([.year, .month], from: startDate))
            endDate = calendar.date(byAdding: .month, value: 1, to: startDateAdjusted ?? startDate)?.addingTimeInterval(-1)
        case .year:
            startDateAdjusted = calendar.date(from: calendar.dateComponents([.year], from: startDate))
            endDate = calendar.date(byAdding: .year, value: 1, to: startDateAdjusted ?? startDate)?.addingTimeInterval(-1)
        }
        
        guard let from = startDateAdjusted, let to = endDate else { return (0, 0, 0) }
        
        let now = Date()
        let filteredTasks = tasks.filter { task in
            guard let taskDate = task.date else { return false }
            return taskDate >= from && taskDate <= to
        }
        
        let completed = filteredTasks.filter { $0.completed }.count
        let missed = filteredTasks.filter { task in
            guard let taskDate = task.date else { return false }
            let taskEndOfDay = calendar.date(bySettingHour: 23, minute: 59, second: 59, of: taskDate) ?? taskDate
            return !task.completed && now > taskEndOfDay
        }.count
        let total = filteredTasks.count
        
        return (completed, missed, total)
    }
    
    func previousPeriodStart(for period: Period, startDate: Date) -> Date {
        switch period {
        case .week:
            return calendar.date(byAdding: .day, value: -7, to: startDate) ?? startDate
        case .month:
            return calendar.date(byAdding: .month, value: -1, to: startDate) ?? startDate
        case .year:
            return calendar.date(byAdding: .year, value: -1, to: startDate) ?? startDate
        }
    }
}

