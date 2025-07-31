//
//  ProfileView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 30.07.2025.
//

import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    // MARK: - Avatar + Name
                    VStack(spacing: 8) {
                        GradientAvatarView()
                            .frame(width: 80, height: 80)
                            .padding(.bottom)
                        
                        Text("Anna Sosnitskaya")
                            .font(.title2.bold())
                            .foregroundColor(Color(.legendTextColor))
                    }
                    .padding(.top, 40)
                    
                    // MARK: - Settings Section
                    VStack(spacing: 16) {
                        SectionView(title: "Settings", items: [
                            ProfileRow(icon: "gearshape", title: "App Settings")
                        ])
                        
                        SectionView(title: "Account", items: [
                            ProfileRow(icon: "person", title: "Change account name"),
                            ProfileRow(icon: "photo", title: "Change account Image")
                        ])
                        
                        SectionView(title: "Uptodo", items: [
                            ProfileRow(icon: "info.circle", title: "About Us"),
                            ProfileRow(icon: "questionmark.circle", title: "FAQ"),
                            ProfileRow(icon: "questionmark.bubble", title: "Help & Feedback"),
                            ProfileRow(icon: "headphones", title: "Support US")
                        ])
                    }
                    
                    // MARK: - Logout
                    Button(action: {
                        // Logout action
                    }) {
                        HStack {
                            Image(systemName: "arrow.right.circle.fill")
                                .foregroundColor(.red)
                            Text("Log out")
                                .foregroundColor(.red)
                            Spacer()
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 40)
                    }
                }
                .padding(.horizontal)
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ProfileView()
}

