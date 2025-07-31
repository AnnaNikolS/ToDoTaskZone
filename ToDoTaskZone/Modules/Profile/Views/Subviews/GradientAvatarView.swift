//
//  GradientAvatarView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 30.07.2025.
//

import SwiftUI

struct GradientAvatarView: View {
    var body: some View {
        RadialGradient(
            gradient: Gradient(colors: [.pink, .purple, .blue]),
            center: .topLeading,
            startRadius: 20,
            endRadius: 100
        )
        .frame(width: 100, height: 100)
        .mask(
            Image(systemName: "person.crop.circle.fill")
                .resizable()
                .scaledToFit()
        )
    }
}

#Preview {
    GradientAvatarView()
}
