//
//  GradientAvatarView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 30.07.2025.
//

import SwiftUI

struct GradientAvatarView: View {
    @AppStorage("avatarImageData") private var avatarImageData: Data?
    
    var body: some View {
        Group {
            if let data = avatarImageData, let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
            } else {
                RadialGradient(
                    gradient: Gradient(colors: [.pink, .purple, .blue]),
                    center: .topLeading,
                    startRadius: 20,
                    endRadius: 100
                )
                .mask(
                    Image(systemName: "person.crop.circle.fill")
                        .resizable()
                        .scaledToFit()
                )
                
            }
        }
        .clipShape(Circle())
        .frame(width: 100, height: 100)
    }
}

#Preview {
    GradientAvatarView()
}
