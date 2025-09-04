//
//  MotivationView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 15.08.2025.
//

import SwiftUI

struct MotivationView: View {
    // MARK: - Properties
    let phrase: String
    
    // MARK: - Body
    var body: some View {
        Text(phrase)
            .font(.subheadline)
            .italic()
            .foregroundColor(.gray)
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(8)
    }
}

#Preview {
    MotivationView(phrase: "Let's get started! You can do more today!")
}
