//
//  Priority.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 29.07.2025.
//

import Foundation

enum Priority: String, CaseIterable, Identifiable {
    case high = "High Priority"       // Самые срочные и важные задачи
    case core = "Core Priority"       // Важные задачи для основного внимания
    case quick = "Quick Priority"     // Быстрые задачи с меньшей важностью
    case low = "Low Priority"         // Задачи, которые можно отложить

    var id: String { rawValue }
}

