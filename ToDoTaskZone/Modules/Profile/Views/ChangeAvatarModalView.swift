//
//  ChangeAvatarModalView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 31.07.2025.
//

import SwiftUI
import PhotosUI

struct ChangeAvatarModalView: View {
    @Binding var isPresented: Bool
    @AppStorage("avatarImageData") private var avatarImageData: Data?
    @State private var selectedItem: PhotosPickerItem?
    @State private var animateContent = false

    var body: some View {
        ZStack {
            Color.black.opacity(animateContent ? 0.7 : 0.0)
                .ignoresSafeArea()
                .onTapGesture {
                    closeModal()
                }

            VStack(spacing: 20) {
                Text("Change account image")
                    .font(.headline)
                    .foregroundColor(.white)

                PhotosPicker(selection: $selectedItem, matching: .images) {
                    Text("Choose Image")
                        .foregroundColor(.white)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 8)
                        .background(Color.purple)
                        .cornerRadius(8)
                }

                HStack {
                    Button("Cancel") {
                        closeModal()
                    }
                    .foregroundColor(.gray)
                    .padding(.horizontal, 70)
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
                withAnimation(.easeOut(duration: 0.25)) {
                    animateContent = true
                }
            }
            .onChange(of: selectedItem) { newItem in
                if let item = newItem {
                    loadImage(from: item)
                }
            }
        }
        .transition(.opacity)
    }

    private func loadImage(from item: PhotosPickerItem) {
        Task {
            if let data = try? await item.loadTransferable(type: Data.self) {
                avatarImageData = data
                closeModal()
            }
        }
    }

    private func closeModal() {
        withAnimation(.easeInOut(duration: 0.25)) {
            animateContent = false
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
            isPresented = false
        }
    }
}

#Preview {
    ChangeAvatarModalView(isPresented: .constant(true))
}
