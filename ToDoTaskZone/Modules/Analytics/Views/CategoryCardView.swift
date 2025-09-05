//
//  CategoryCardView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 31.08.2025.
//

import SwiftUI

struct CategoryCardView: View {
    @EnvironmentObject var viewModel: TasksViewModel
    
    // MARK: - Computed Properties
    private var topCategories: [(category: Category, count: Int, percentage: Double)] {
        let data = viewModel.completedTasksByCategory(in: viewModel.selectedPeriod)
        let total = data.values.reduce(0, +)
        
        let mapped: [(category: Category, count: Int, percentage: Double)] = data.map { (key, value) in
            let percentage = total > 0 ? Double(value) / Double(total) * 100 : 0.0
            return (category: key, count: value, percentage: percentage)
        }
        
        let filtered = mapped.filter { $0.count > 0 }
        let sorted = filtered.sorted { item1, item2 in
            if item1.count != item2.count {
                return item1.count > item2.count
            }
            let name1 = NSLocalizedString(item1.category.rawValue, comment: "")
            let name2 = NSLocalizedString(item2.category.rawValue, comment: "")
            return name1 < name2
        }
        let top3 = sorted.prefix(3)
        
        return Array(top3)
    }
    
    // MARK: - Body
    var body: some View {
        HStack(spacing: 24) {
            chartView
            VStack(alignment: .leading, spacing: 8) {
                titleView
                insightsView
            }
        }
        .padding()
        .background(Color(UIColor.cardColor))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .padding(.horizontal)
    }
    
    // MARK: - Subviews
    private var titleView: some View {
        HStack(alignment: .firstTextBaseline) {
            Text("Categories")
                .font(.title2.bold())
                .foregroundStyle(.primary)
                .minimumScaleFactor(0.8)
            Spacer()
            Image(systemName: "chevron.forward.circle.fill")
                .font(.title2)
                .foregroundStyle(Color(.systemGray2))
        }
    }
    
    private var chartView: some View {
        PieChartView(data: viewModel.completedTasksByCategory(in: viewModel.selectedPeriod))
            .frame(width: 130, height: 130)
    }
    
    private var insightsView: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Top categories:")
                .font(.headline.bold())
                .foregroundStyle(.secondary)
                .minimumScaleFactor(0.8)
            
            if topCategories.isEmpty {
                HStack(spacing: 4) {
                    Circle()
                        .fill(.gray.opacity(0.3))
                        .frame(width: 8, height: 8)
                    Text("No data")
                        .font(.headline)
                        .foregroundStyle(.primary)
                        .minimumScaleFactor(0.8)
                }
            } else {
                ForEach(topCategories, id: \.category) { item in
                    HStack(spacing: 4) {
                        Circle()
                            .fill(item.category.color)
                            .frame(width: 8, height: 8)
                        Text(item.category == .notSelected ? "Other" : item.category.localizedName)
                            .font(.headline)
                            .minimumScaleFactor(0.8)
                        Text("\(item.count) (\(Int(item.percentage))%)")
                            .font(.headline.bold())
                            .minimumScaleFactor(0.8)
                    }
                }
            }
            Spacer()
        }
    }
}

#Preview {
    CategoryCardView()
        .environmentObject(TasksViewModel())
}
