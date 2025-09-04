//
//  CategoryDetailView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 31.08.2025.
//

import SwiftUI

struct CategoryDetailView: View {
    @EnvironmentObject var viewModel: TasksViewModel
    let period: Period
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Completed Tasks")
                    .font(.headline)
                    .padding(.horizontal)
                
                GeometryReader { geometry in
                    if geometry.size.width > 500 {
                        HStack(alignment: .top) {
                            PieChartView(data: viewModel.completedTasksByCategory(in: period))
                                .frame(width: 200, height: 200)
                            LegendView(data: viewModel.completedTasksByCategory(in: period))
                        }
                    } else {
                        VStack {
                            PieChartView(data: viewModel.completedTasksByCategory(in: period))
                                .frame(height: 200)
                            LegendView(data: viewModel.completedTasksByCategory(in: period))
                        }
                    }
                }
                .frame(height: 250)
                .padding(.horizontal)
                
                Text("Missed Tasks")
                    .font(.headline)
                    .padding(.horizontal)
                
                GeometryReader { geometry in
                    if geometry.size.width > 500 {
                        HStack(alignment: .top) {
                            PieChartView(data: viewModel.missedTasksByCategory(in: period))
                                .frame(width: 200, height: 200)
                            LegendView(data: viewModel.missedTasksByCategory(in: period))
                        }
                    } else {
                        VStack {
                            PieChartView(data: viewModel.missedTasksByCategory(in: period))
                                .frame(height: 200)
                            LegendView(data: viewModel.missedTasksByCategory(in: period))
                        }
                    }
                }
                .frame(height: 250)
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
        .navigationTitle("Category Analytics")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemBackground))
        .onAppear {
            UINavigationBarAppearance.setupAnalyticsNavigationBarAppearance()
        }
    }
}

#Preview {
    CategoryDetailView(period: .week)
        .environmentObject(TasksViewModel())
}
