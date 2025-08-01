//
//  HelpFeedbackView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 01.08.2025.
//

import SwiftUI

struct HelpFeedbackView: View {
    @State private var message = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Let us know how we can improve Uptodo or help you with something.")
                .font(.headline)

            TextEditor(text: $message)
                .frame(height: 150)
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray))

            Button("Send Feedback") {
                // Обработка отправки
            }
            .buttonStyle(.borderedProminent)

            Text("Or contact us at: support@uptodo.app")
                .foregroundColor(.blue)

            Spacer()
        }
        .padding()
        .navigationTitle("Help & Feedback")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    HelpFeedbackView()
}
