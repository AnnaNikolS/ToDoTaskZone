//
//  SupportUsView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 01.08.2025.
//

import SwiftUI

struct SupportUsView: View {
    var body: some View {
        VStack(spacing: 24) {
            Text("Thank you for using Task Zone!")
                .font(.title2.bold())
                .multilineTextAlignment(.center)

            Button("Rate Us on the App Store") {
                // Открыть ссылку на App Store
            }

            Button("Share Uptodo") {
                // Поделиться
            }

            Button("Support Development") {
                // Переход к донату/подписке
            }

            Spacer()
        }
        .padding()
        .navigationTitle("Support Us")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    SupportUsView()
}
