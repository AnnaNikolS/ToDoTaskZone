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
    @Published var selectedPeriod: Period = .week 
    private var tasks: [TaskEntity] = []
    private var calendar = Calendar.current
    
    // MARK: - Methods
    func updateTrends(with tasks: [TaskEntity], for period: Period, startDate: Date) {
        self.tasks = tasks
        self.selectedPeriod = period 
        let currentData = calculatePeriodData(for: period, startDate: startDate)
        let prevData = calculatePeriodData(for: period, startDate: previousPeriodStart(for: period, startDate: startDate))
        
        let currentCompleted = currentData.completed
        let prevCompleted = prevData.completed
        let currentMissed = currentData.missed
        let prevMissed = prevData.missed
        
        completionDifference = currentCompleted - prevCompleted
        missedDifference = currentMissed - prevMissed
    }
    
    func calculatePeriodData(for period: Period, startDate: Date) -> (completed: Int, missed: Int, total: Int) {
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
