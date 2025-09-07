//
//  StreakView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 15.08.2025.
//

import SwiftUI

struct StreakView: View {
    // MARK: - Properties
    let streak: Int
    let motivationPhrase: LocalizedStringKey
    
    // MARK: - Body
    var body: some View {
        HStack {
            Image(systemName: "flame.fill")
                .foregroundColor(.orange)
                .font(.title2)
            Text("\(streak) day streak")
                .font(.headline)
                .foregroundColor(Color(.legendTextColor))
            Spacer()
            Text(motivationPhrase)
                .font(.subheadline)
                .italic()
                .foregroundColor(Color(.legendTextColor.withAlphaComponent(0.6)))
        }
        .padding()
        .background(.tertiary.opacity(0.25))
        .cornerRadius(16)
    }
}

#Preview {
    StreakView(streak: 3, motivationPhrase: "Great job! Keep it up!")
}
