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
                RadialGradientIcons(systemName: "person.crop.circle.fill", startRadius: 22, endRadius: 125)
            }
        }
        .clipShape(Circle())
        .frame(width: 100, height: 100)
    }
}

#Preview {
    AvatarView()
}
