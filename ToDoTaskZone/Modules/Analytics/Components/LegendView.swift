//
//  LegendView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 31.08.2025.
//

import SwiftUI

struct LegendView: View {
    let data: [Category: Int]
    
    var body: some View {
        let sortedData = data
            .filter { $0.value > 0 }
            .sorted { $0.value > $1.value }
        
        VStack(alignment: .leading, spacing: 8) {
            ForEach(sortedData, id: \.key) { category, count in
                HStack(spacing: 8) {
                    Circle()
                        .fill(category.color)
                        .frame(width: 10, height: 10)
                    Text(category == .notSelected ? "Other".localized : category.localizedName)
                        .font(.subheadline)
                }
            }
        }
    }
}

#Preview {
    CategoryCardView()
        .environmentObject(TasksViewModel())
}
