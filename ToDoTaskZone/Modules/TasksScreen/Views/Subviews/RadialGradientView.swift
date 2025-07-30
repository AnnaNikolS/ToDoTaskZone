//
//  RadialGradientView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 28.07.2025.
//

import SwiftUI

struct RadialGradientView: View {
    // MARK: - Properties
    let colors: [Color]
    let location: UnitPoint
    let endRadius: CGFloat
    let startRadius: CGFloat
    
    // MARK: - Body
    var body: some View {
        RadialGradient(
            colors: colors,
            center: location,
            startRadius: startRadius,
            endRadius: endRadius
        )
        .ignoresSafeArea()
    }
}
