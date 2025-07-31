//
//  ChangeAvatarModalView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 31.07.2025.
//

import SwiftUI
import PhotosUI

struct ChangeAvatarModalView: View {
    // MARK: - Properties
    @Binding var isPresented: Bool
    @ObservedObject var manager = UserProfileManager.shared
    @State private var selectedItem: PhotosPickerItem?
    @State private var animateContent = false
    
    // MARK: - Body
    var body: some View {
        ZStack {
            Color.black.opacity(animateContent ? 0.7 : 0.0)
                .ignoresSafeArea()
                .onTapGesture {
                    closeModal()
                }
            VStack(spacing: 10) {
                Text("Change account image")
                    .font(.headline)
                    .foregroundColor(Color(UIColor.legendTextColor))
                    .padding(.bottom, 8)
                PhotosPicker(selection: $selectedItem, matching: .images) {
                    Text("Choose Image")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(Color.blue)
                        .cornerRadius(8)
                }
                .padding(.horizontal, 16)
                Button(action: {
                    deleteImage()
                }) {
                    Text("Delete Image")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(Color.red)
                        .cornerRadius(8)
                }
                .padding(.horizontal, 16)
                Button(action: {
                    closeModal()
                }) {
                    Text("Cancel")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(Color(UIColor.systemGray3))
                        .cornerRadius(8)
                        .padding(.horizontal, 16)
                }
            }
            .padding()
            .background(Color(.secondarySystemBackground))
            .cornerRadius(12)
            .padding(.horizontal, 40)
            .frame(maxWidth: .infinity)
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
    
    // MARK: - Private Methods
    private func loadImage(from item: PhotosPickerItem) {
        Task {
            if let data = try? await item.loadTransferable(type: Data.self) {
                manager.updateAvatar(data)
                closeModal()
            }
        }
    }
    
    private func deleteImage() {
        manager.updateAvatar(nil)
        closeModal()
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
