//
//  ProfileRow.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 31.07.2025.
//

import SwiftUI

struct ProfileRow: View, Identifiable {
    // MARK: - Properties
    let id = UUID()
    var icon: String
    var title: String
    
    // MARK: - Body
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(Color(.legendTextColor))
                .frame(width: 24)
            Text(title)
                .foregroundColor(Color(.legendTextColor))
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color(.secondarySystemBackground).opacity(0.4))
        .cornerRadius(10)
    }
}
