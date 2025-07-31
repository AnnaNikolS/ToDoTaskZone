//
//  ChangeNameModalView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 31.07.2025.
//

import SwiftUI

struct ChangeNameModalView: View {
    @Binding var isPresented: Bool
    @AppStorage("accountName") private var accountName: String = "Your Name"
    @State private var tempName: String = ""
    @State private var animateContent = false

    var body: some View {
        ZStack {
            Color.black.opacity(animateContent ? 0.7 : 0.0)
                .ignoresSafeArea()
                .onTapGesture {
                    withAnimation(.easeInOut(duration: 0.25)) {
                        animateContent = false
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                        isPresented = false
                    }
                }

            VStack(spacing: 20) {
                Text("Change account name")
                    .font(.headline)
                    .foregroundColor(.white)

                TextField("", text: $tempName)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)

                HStack {
                    Button("Cancel") {
                        withAnimation(.easeInOut(duration: 0.25)) {
                            animateContent = false
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                            isPresented = false
                        }
                    }
                    .foregroundColor(.gray)

                    Spacer()

                    Button("Edit") {
                        withAnimation(.easeInOut(duration: 0.25)) {
                            animateContent = false
                        }
                        accountName = tempName
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                            isPresented = false
                        }
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 8)
                    .background(Color.purple)
                    .cornerRadius(8)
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
                tempName = accountName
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
