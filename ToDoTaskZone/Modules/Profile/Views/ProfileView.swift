//
//  ProfileView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 30.07.2025.
//

import SwiftUI

struct ProfileView: View {
    // MARK: - Properties
    @State private var showChangeNameModal = false
    @State private var showChangeAvatarModal = false
    @StateObject private var manager = UserProfileManager.shared
    
    // MARK: - Body
    var body: some View {
        ZStack {
            NavigationStack {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 24) {
                        // MARK: - Avatar + Name
                        VStack(spacing: 8) {
                            AvatarView()
                                .frame(width: 80, height: 80)
                                .padding(.bottom)
                            Text(manager.profile?.name ?? "Your Name")
                                .font(.title2.bold())
                                .foregroundColor(Color(.legendTextColor))
                        }
                        .padding(.top, 40)
                        
                        // MARK: - Settings Section
                        VStack(spacing: 16) {
                            SectionView(title: "Settings", items: [
                                ProfileRow(icon: "gearshape", title: "App Settings")
                            ])
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Account")
                                    .font(.headline)
                                    .foregroundColor(Color(.legendTextColor))
                                    .padding(.horizontal)
                                Button(action: {
                                    showChangeNameModal = true
                                }) {
                                    ProfileRow(icon: "person", title: "Change account name")
                                }
                                Button(action: {
                                    showChangeAvatarModal = true
                                }) {
                                    ProfileRow(icon: "photo", title: "Change account Image")
                                }
                            }
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Uptodo")
                                    .font(.headline)
                                    .foregroundColor(Color(.legendTextColor))
                                    .padding(.horizontal)
                                
                                NavigationLink(destination: AboutUsView()) {
                                    ProfileRow(icon: "info.circle", title: "About Us")
                                }
                                
                                NavigationLink(destination: FAQView()) {
                                    ProfileRow(icon: "questionmark.circle", title: "FAQ")
                                }
                                
                                NavigationLink(destination: HelpFeedbackView()) {
                                    ProfileRow(icon: "questionmark.bubble", title: "Help & Feedback")
                                }
                            }
                        }
                        // MARK: - Logout
                        Button(action: {
                            // Logout action
                        }) {
                            HStack {
                                HStack {
                                    Image(systemName: "arrow.right.circle.fill")
                                        .foregroundColor(.white)
                                    Text("Log out")
                                        .foregroundColor(.white)
                                        .bold()
                                }
                                .padding(8)
                                .background(
                                    Capsule()
                                        .foregroundStyle(.red)
                                )
                                Spacer()
                            }
                            .padding(.bottom, 40)
                        }
                    }
                    .padding(.horizontal)
                }
                .navigationTitle("Profile")
                .navigationBarTitleDisplayMode(.inline)
            }
            // MARK: - Modals
            if showChangeNameModal {
                ChangeNameModalView(isPresented: $showChangeNameModal)
            }
            if showChangeAvatarModal {
                ChangeAvatarModalView(isPresented: $showChangeAvatarModal)
            }
        }
    }
}

#Preview {
    ProfileView()
}
