//
//  Priority.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 29.07.2025.
//

import Foundation
import SwiftUI

enum Priority: String, CaseIterable, Identifiable {
    case high = "high_priority"       // Самые срочные и важные задачи
    case core = "core_priority"       // Важные задачи для основного внимания
    case quick = "quick_priority"     // Быстрые задачи с меньшей важностью
    case low = "low_priority"         // Задачи, которые можно отложить
    
    var id: String { rawValue }
    
    var localizedName: LocalizedStringKey {
        LocalizedStringKey(rawValue)
    }
}
