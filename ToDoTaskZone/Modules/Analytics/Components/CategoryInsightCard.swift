//
//  CategoryInsightCard.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 01.09.2025.
//

import SwiftUI

struct CategoryInsightCard: View {
    // MARK: - Properties
    @EnvironmentObject var viewModel: TasksViewModel
    @EnvironmentObject var trendViewModel: TrendViewModel
    
    private var selectedPeriod: Period {
        trendViewModel.selectedPeriod
    }
    
    // MARK: - Body
    var body: some View {
        let category = viewModel.mostActiveCategory(in: selectedPeriod)
        
        VStack {
            if let category = category, category != .notSelected {
                HStack(spacing: 8) {
                    Image(systemName: category.iconName)
                        .foregroundStyle(category.color)
                        .font(.title2)
                    Text("Category \(category.rawValue.prefix(15)) is your most active.")
                        .font(.headline)
                        .foregroundStyle(.primary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .lineLimit(2)
                        .minimumScaleFactor(0.8)
                }
                .frame(maxWidth: .infinity)
            } else if category == .notSelected {
                HStack(spacing: 8) {
                    Image(systemName: "tag.fill")
                        .foregroundStyle(.yellow)
                        .font(.title2)
                    Text("Try categorizing your 'Other' tasks to see clearer patterns!")
                        .font(.headline)
                        .foregroundStyle(.primary)
                }
            } else {
                HStack(spacing: 8) {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                        .font(.title2)
                    Text("Assign categories to your tasks to track your focus!")
                        .font(.headline)
                        .foregroundStyle(.primary)
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.tertiary.opacity(0.25))
        .cornerRadius(16)
        .padding(.horizontal, 16)
        .padding(.top, -8)
    }
}

#Preview {
    CategoryInsightCard()
        .environmentObject(TasksViewModel())
        .environmentObject(TrendViewModel())
}
