//
//  SectionView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 31.07.2025.
//

import SwiftUI

struct SectionView: View {
    // MARK: - Properties
    let title: String
    let items: [ProfileRow]
    
    // MARK: - Body
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundColor(Color(.legendTextColor))
                .padding(.horizontal)
            ForEach(items) { item in
                NavigationLink(destination: PlaceholderView(title: item.title)) {
                    item
                }
            }
        }
    }
}
