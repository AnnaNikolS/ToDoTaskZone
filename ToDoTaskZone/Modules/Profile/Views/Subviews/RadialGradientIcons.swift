//
//  RadialGradientIcons.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 02.08.2025.
//

import SwiftUI

struct RadialGradientIcons: View {
    var systemName: String
    var startRadius: CGFloat
    var endRadius: CGFloat
    
    var body: some View {
        RadialGradient(
            gradient: Gradient(colors: [Color(.pinkTZ), Color(.pupleTZ), Color(.blueTZ)]),
            center: .topLeading,
            startRadius: startRadius,
            endRadius: endRadius
        )
        .mask(
            Image(systemName: systemName)
                .resizable()
                .scaledToFit()
        )
    }
}
