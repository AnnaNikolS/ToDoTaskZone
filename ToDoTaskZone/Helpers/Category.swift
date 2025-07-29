//
//  Category.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 29.07.2025.
//

import Foundation

enum Category: String, CaseIterable, Identifiable {
    case notSelected = "Not Selected"
    case holiday     = "Holiday"
    case work        = "Work"
    case sport       = "Sport"
    case education   = "Education"
    case music       = "Music"
    case health      = "Health"
    case movie       = "Movie"
    case social      = "Social"
    case home        = "Home"

    var id: String { rawValue }
}

