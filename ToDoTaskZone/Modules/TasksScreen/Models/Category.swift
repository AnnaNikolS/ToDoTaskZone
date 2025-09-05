//
//  Category.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 29.07.2025.
//

import SwiftUI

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
    case home        = "category home"
    
    var id: String { rawValue }
    
    var iconName: String {
        switch self {
        case .notSelected: return "questionmark.circle.fill"
        case .holiday:     return "birthday.cake.fill"
        case .work:        return "briefcase.fill"
        case .sport:       return "figure.run"
        case .education:   return "book.fill"
        case .music:       return "music.note.list"
        case .health:      return "cross.case.fill"
        case .movie:       return "film.fill"
        case .social:      return "person.2.fill"
        case .home:        return "house.fill"
        }
    }
    
    var color: Color {
        switch self {
        case .notSelected: return .gray
        case .holiday:     return .orange
        case .work:        return .blue
        case .sport:       return .brightRed
        case .education:   return .purple
        case .music:       return .brightPink
        case .health:      return .brightOrange
        case .movie:       return .brightIndigo
        case .social:      return .brightMint
        case .home:        return .green
        }
    }
    
    var localizedName: LocalizedStringKey {
        LocalizedStringKey(rawValue)
    }
    
    var localizedString: String {
        NSLocalizedString(rawValue, comment: "")
    }
}
