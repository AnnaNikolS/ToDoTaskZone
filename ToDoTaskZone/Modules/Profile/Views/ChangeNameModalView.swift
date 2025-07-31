//
//  ChangeNameModalView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 31.07.2025.
//

import SwiftUI

struct ChangeNameModalView: View {
    // MARK: - Properties
    @Binding var isPresented: Bool
    @ObservedObject var manager = UserProfileManager.shared
    @State private var tempName: String = ""
    @State private var animateContent = false
    
    // MARK: - Body
    var body: some View {
        ZStack {
            Color.black.opacity(animateContent ? 0.55 : 0.0)
                .ignoresSafeArea()
                .onTapGesture {
                    withAnimation(.easeInOut(duration: 0.25)) {
                        animateContent = false
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                        isPresented = false
                    }
                }
            VStack(spacing: 10) {
                Text("Change account name")
                    .font(.headline)
                    .foregroundColor(Color(UIColor.legendTextColor))
                    .padding(.bottom, 8)
                TextField("", text: $tempName)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)
                HStack(spacing: 8) {
                    Button(action: {
                        withAnimation(.easeInOut(duration: 0.25)) {
                            animateContent = false
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                            isPresented = false
                        }
                    }) {
                        Text("Cancel")
                            .foregroundColor(.white)
                            .padding(.horizontal, 24)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                            .background(Color(UIColor.systemGray3))
                            .cornerRadius(8)
                    }
                    Spacer()
                    Button(action: {
                        withAnimation(.easeInOut(duration: 0.25)) {
                            animateContent = false
                        }
                        manager.updateName(tempName)
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                            isPresented = false
                        }
                    }) {
                        Text("Edit")
                            .foregroundColor(.white)
                            .padding(.horizontal, 24)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                            .background(Color.blue)
                            .cornerRadius(8)
                    }
                }
                .padding(.horizontal)
            }
            .padding()
            .background(Color(.secondarySystemBackground))
            .cornerRadius(12)
            .padding(.horizontal, 40)
            .opacity(animateContent ? 1 : 0)
            .scaleEffect(animateContent ? 1 : 0.9)
            .onAppear {
                tempName = manager.profile?.name ?? ""
                withAnimation(.easeOut(duration: 0.25)) {
                    animateContent = true
                }
            }
        }
        .transition(.opacity)
    }
}

#Preview {
    ChangeNameModalView(isPresented: .constant(true))
}
