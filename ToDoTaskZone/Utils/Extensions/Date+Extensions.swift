//
//  Date+Extensions.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 02.08.2025.
//

import Foundation

extension Date {
    var startOfWeek: Date? {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: self)
        return calendar.date(from: components)
    }
    
    func isSameDay(as otherDate: Date) -> Bool {
        Calendar.current.isDate(self, inSameDayAs: otherDate)
    }
}

