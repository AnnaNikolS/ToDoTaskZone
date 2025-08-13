////
////  BarChartCompletedTasksViewModel.swift
////  ToDoTaskZone
////
////  Created by Анна Сосницкая on 14.08.2025.
////
//
//import Foundation
//import Combine
//
//class BarChartCompletedTasksViewModel: ObservableObject {
//    @Published var currentOffset: Int = 0
//    @Published var tasks: [TaskEntity] = []
//    
//    private var tasksViewModel: TasksViewModel
//    private var cancellables = Set<AnyCancellable>()
//    
//    init(tasksViewModel: TasksViewModel) {
//        self.tasksViewModel = tasksViewModel
//        bindViewModel()
//    }
//    
//    private func bindViewModel() {
//        tasksViewModel.$tasks
//            .assign(to: \.tasks, on: self)
//            .store(in: &cancellables)
//    }
//    
//    func periodData(for period: Period, offset: Int) -> [BarChartData] {
//        let calendar = Calendar.current
//        var result: [BarChartData] = []
//        
//        let startDate: Date
//        switch period {
//        case .week:
//            startDate = calendar.date(byAdding: .weekOfYear, value: offset, to: calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: Date()))!)!
//        case .month:
//            startDate = calendar.date(byAdding: .month, value: offset, to: calendar.date(from: calendar.dateComponents([.year, .month], from: Date()))!)!
//        case .year:
//            startDate = calendar.date(byAdding: .year, value: offset, to: calendar.date(from: calendar.dateComponents([.year], from: Date()))!)!
//        }
//        
//        switch period {
//        case .week:
//            for i in 0...6 {
//                if let day = calendar.date(byAdding: .day, value: i, to: startDate) {
//                    let count = tasks.filter {
//                        $0.completed && calendar.isDate($0.date ?? Date.distantPast, inSameDayAs: day)
//                    }.count
//                    result.append(BarChartData(day: day, tasksCompleted: count))
//                }
//            }
//        case .month:
//            guard let monthEnd = calendar.date(byAdding: .month, value: 1, to: startDate)?.addingTimeInterval(-1) else { return result }
//            var currentDate = startDate
//            while currentDate <= monthEnd {
//                let count = tasks.filter {
//                    guard let taskDate = $0.date else { return false }
//                    return $0.completed && calendar.isDate(taskDate, inSameDayAs: currentDate)
//                }.count
//                result.append(BarChartData(day: currentDate, tasksCompleted: count))
//                if let nextDate = calendar.date(byAdding: .day, value: 1, to: currentDate) {
//                    currentDate = nextDate
//                } else {
//                    break
//                }
//            }
//        case .year:
//            for i in 0..<12 {
//                if let monthStart = calendar.date(byAdding: .month, value: i, to: startDate) {
//                    guard let monthEnd = calendar.date(byAdding: .month, value: 1, to: monthStart)?.addingTimeInterval(-1) else { continue }
//                    let count = tasks.filter {
//                        guard let taskDate = $0.date else { return false }
//                        return $0.completed && taskDate >= monthStart && taskDate <= monthEnd
//                    }.count
//                    result.append(BarChartData(day: monthStart, tasksCompleted: count))
//                }
//            }
//        }
//        return result
//    }
//    
//    func periodIntervalText(for period: Period) -> String {
//        let calendar = Calendar.current
//        let formatter = DateFormatter()
//        formatter.dateFormat = "d MMMM yyyy"
//        formatter.locale = Locale(identifier: "ru_RU")
//        
//        let startDate = periodData(for: period, offset: currentOffset).first?.day ?? Date()
//        switch period {
//        case .week:
//            if let weekEnd = calendar.date(byAdding: .day, value: 6, to: startDate) {
//                return "\(formatter.string(from: startDate)) - \(formatter.string(from: weekEnd))"
//            }
//        case .month:
//            formatter.dateFormat = "MMMM yyyy"
//            return formatter.string(from: startDate)
//        case .year:
//            let year = calendar.component(.year, from: startDate)
//            return "\(year) г."
//        }
//        return ""
//    }
//    
//    func firstLetterOfDay(from date: Date) -> String {
//        let calendar = Calendar.current
//        let weekday = calendar.component(.weekday, from: date)
//        let oneLetterDaySymbols = ["S", "M", "T", "W", "T", "F", "S"]
//        return oneLetterDaySymbols[weekday - 1]
//    }
//    
//    func previousPeriod() {
//        currentOffset -= 1
//    }
//    
//    func nextPeriod() {
//        currentOffset += 1
//    }
//}
