//
//  Period.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 06.08.2025.
//

import Foundation
import SwiftUI

enum Period: String, CaseIterable {
    case week, month, year
    
    var displayName: LocalizedStringKey {
        switch self {
        case .week: return "This Week"
        case .month: return "This Month"
        case .year: return "This Year"
        }
    }
}
