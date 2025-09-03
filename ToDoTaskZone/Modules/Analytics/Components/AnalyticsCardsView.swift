//
//  AnalyticsCardsView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 02.09.2025.
//

import SwiftUI

struct AnalyticsCardsView: View {
    // MARK: - Properties
    @EnvironmentObject var viewModel: TasksViewModel
    @EnvironmentObject var trendViewModel: TrendViewModel
    
    // MARK: - Body
    var body: some View {
        VStack(spacing: 16) {
            // MARK: - Completed Tasks Card
            NavigationLink {
                BarChartCompletedTasksView(initialPeriod: viewModel.selectedPeriod)
            } label: {
                CompletedTasksCard(
                    completedCount: viewModel.completedTasksCount(in: viewModel.selectedPeriod),
                    totalCount: viewModel.totalTasksCount(in: viewModel.selectedPeriod)
                )
                .id(viewModel.selectedPeriod)
                .contentShape(Rectangle())
                .padding([.leading, .trailing])
            }
            .buttonStyle(PlainButtonStyle())
            
            // MARK: - Missed Tasks Card
            NavigationLink {
                BarChartMissedTasksView(initialPeriod: viewModel.selectedPeriod)
            } label: {
                MissedTasksCard(
                    missedCount: viewModel.missedTasksCount(in: viewModel.selectedPeriod),
                    totalCount: viewModel.totalTasksCount(in: viewModel.selectedPeriod)
                )
                .id(viewModel.selectedPeriod)
                .contentShape(Rectangle())
                .padding([.leading, .trailing])
            }
            .buttonStyle(PlainButtonStyle())
            
            // MARK: - Trend Cards (Conditional)
            if trendViewModel.hasTrendData[trendViewModel.periodKey(period: viewModel.selectedPeriod, date: Date())] ?? false {
                TrendCards()
                    .environmentObject(trendViewModel)
            }
            
            // MARK: - Category Detail Card
            NavigationLink {
                CategoryDetailView(period: viewModel.selectedPeriod)
            } label: {
                CategoryCardView()
                    .id(viewModel.selectedPeriod)
                    .contentShape(Rectangle())
            }
            .buttonStyle(PlainButtonStyle())
            
            // MARK: - Category Insight Card
            CategoryInsightCard()
                .padding(.bottom, 32)
                .environmentObject(trendViewModel)
                .environmentObject(viewModel)
        }
        .padding(.top, 10)
    }
}
