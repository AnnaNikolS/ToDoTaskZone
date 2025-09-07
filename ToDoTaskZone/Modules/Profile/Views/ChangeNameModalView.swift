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
            Color(UIColor.systemBackground).opacity(animateContent ? 0.4 : 0.0)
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
                TextField("emptyString".localized, text: $tempName)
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
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                            .background(.gray.opacity(0.8))
                            .cornerRadius(8)
                    }
                    .padding(.leading)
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
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                            .background(Color.blue)
                            .cornerRadius(8)
                    }
                    .padding(.trailing)
                }
            }
            .padding()
            .background(TransparentBlurView(removeAllFilters: false)
                .blur(radius: 0, opaque: true)
                .background(.white.opacity(0.05)))
            .clipShape(RoundedRectangle(cornerRadius: 25, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 25)
                    .stroke(Color.white.opacity(0.10), lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.2), radius: 20)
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
    }
}

#Preview {
    ChangeNameModalView(isPresented: .constant(true))
}
