//
//  CalendarGridViewModel.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 28.07.2025.
//

import SwiftUI
import CoreData

final class CalendarGridViewModel: ObservableObject {
    // MARK: - Properties
    @Published var currentDate: Date
    @Published var selectedDate: Date? = nil
    @Published var tasks: [TaskEntity]
    
    private var locale: Locale {
        Locale(
            identifier: UserDefaults.standard.string(forKey: "selectedLanguage")
            ?? Locale.preferredLanguages.first
            ?? "ru"
        )
    }
    
    private var calendar: Calendar {
        var cal = Calendar.current
        cal.locale = locale
        cal.firstWeekday = 2
        return cal
    }
    
    var weekdaysArray: [String] {
        let langCode = locale.language.languageCode?.identifier ?? "ru"
        
        if langCode.starts(with: "ru") {
            return ["ПН","ВТ","СР","ЧТ","ПТ","СБ","ВС"]
        } else {
            return ["M","T","W","T","F","S","S"]
        }
    }
    
    // MARK: - Initializer
    init(currentDate: Date, tasks: [TaskEntity]) {
        self.currentDate = currentDate
        self.tasks = tasks
    }
    
    var daysInMonth: Int {
        calendar.range(of: .day, in: .month, for: currentDate)?.count ?? 30
    }
    
    var firstDayOfWeek: Int {
        let firstDay = calendar.component(.weekday, from: firstDateOfMonth)
        return (firstDay == 1 ? 6 : firstDay - 2)
    }
    
    var firstDateOfMonth: Date {
        calendar.date(from: calendar.dateComponents([.year, .month], from: currentDate))!
    }
    
    func tasksForDate(_ date: Date) -> [TaskEntity] {
        tasks.filter { calendar.isDate($0.date ?? Date(), inSameDayAs: date) }
    }
    
    func hasCompletedTasksForDate(_ date: Date) -> Bool {
        tasksForDate(date).contains { $0.completed }
    }
    
    var days: [Date] {
        (1...daysInMonth).compactMap { day in
            calendar.date(byAdding: .day, value: day - 1, to: firstDateOfMonth)
        }
    }
    
    var currentWeekDates: [Date] {
        guard let weekInterval = calendar.dateInterval(of: .weekOfMonth, for: currentDate) else { return [] }
        let startOfWeek = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: weekInterval.start))!
        return (0..<7).compactMap { calendar.date(byAdding: .day, value: $0, to: startOfWeek) }
    }
    
    func selectDate(_ date: Date) {
        if let selected = selectedDate,
           calendar.isDate(selected, inSameDayAs: date) {
            selectedDate = nil
        } else {
            selectedDate = date
        }
    }
}
