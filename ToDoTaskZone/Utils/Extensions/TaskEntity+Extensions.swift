//
//  TaskEntity+Extensions.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 29.07.2025.
//

import Foundation
import CoreData

extension TaskEntity {
    var priority: Priority {
        get { Priority(rawValue: priorityRaw ?? "") ?? .high }
        set { priorityRaw = newValue.rawValue }
    }

    var category: Category {
        get { Category(rawValue: categoryRaw ?? "") ?? .notSelected }
        set { categoryRaw = newValue.rawValue }
    }
}
