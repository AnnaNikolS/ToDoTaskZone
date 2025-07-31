//
//  AvatarView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 30.07.2025.
//

import SwiftUI

struct AvatarView: View {
    // MARK: - Properties
    @ObservedObject var manager = UserProfileManager.shared
    
    // MARK: - Body
    var body: some View {
        Group {
            if let data = manager.profile?.avatarImage, let image = UIImage(data: data) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .clipShape(Circle())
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
    AvatarView()
}
