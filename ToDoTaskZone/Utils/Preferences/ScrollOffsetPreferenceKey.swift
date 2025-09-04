//
//  ScrollOffsetPreferenceKey.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 11.08.2025.
//

import SwiftUI

struct ScrollOffsetPreferenceKey: PreferenceKey {
    static var defaultValue: CGPoint = .zero
    static func reduce(value: inout CGPoint, nextValue: () -> CGPoint) {}
}
