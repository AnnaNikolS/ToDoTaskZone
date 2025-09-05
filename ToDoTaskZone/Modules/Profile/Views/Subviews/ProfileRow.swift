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
    var titleKey: LocalizedStringKey
    
    // MARK: - Body
    var body: some View {
        HStack {
            RadialGradientIcons(systemName: icon, startRadius: 5, endRadius: 25)
                .frame(width: 24)
            Text(titleKey)
                .foregroundColor(Color(.legendTextColor))
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color(.secondarySystemBackground).opacity(0.7))
        .cornerRadius(10)
    }
}
