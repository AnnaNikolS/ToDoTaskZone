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
    var titleKey: String
    
    var body: some View {
        HStack {
            RadialGradientIcons(systemName: icon, startRadius: 5, endRadius: 25)
                .frame(width: 20, height: 20)
                .scaledToFit()
            Text(titleKey.localized)
                .foregroundColor(Color(.legendTextColor))
                .padding(.leading, 4)
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .frame(height: 54)
        .background(Color(.secondarySystemBackground).opacity(0.7))
        .cornerRadius(10)
    }
}
