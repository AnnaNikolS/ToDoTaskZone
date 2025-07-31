//
//  ProfileRow.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 31.07.2025.
//

import SwiftUI

struct ProfileRow: View, Identifiable {
    let id = UUID()
    var icon: String
    var title: String

    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(Color(.legendTextColor))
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
