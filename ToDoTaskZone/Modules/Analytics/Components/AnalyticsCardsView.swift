//
//  AnalyticsCardsView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 02.09.2025.
//

import SwiftUI

struct AnalyticsCardsView: View {
    @EnvironmentObject var viewModel: TasksViewModel
    @EnvironmentObject var trendViewModel: TrendViewModel
    
    var body: some View {
        VStack(spacing: 16) {
            StreakView(streak: viewModel.currentStreak(), motivationPhrase: viewModel.motivationPhrase())
                .padding([.leading, .trailing])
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
            
            if trendViewModel.hasTrendData[trendViewModel.periodKey(period: viewModel.selectedPeriod, date: Date())] ?? false {
                TrendCards()
                    .environmentObject(trendViewModel)
            }
            NavigationLink {
                CategoryDetailView(period: viewModel.selectedPeriod)
            } label: {
                CategoryCardView()
                    .id(viewModel.selectedPeriod)
                    .contentShape(Rectangle())
            }
            .buttonStyle(PlainButtonStyle())
            CategoryInsightCard()
                .environmentObject(trendViewModel)
                .environmentObject(viewModel)
        }
        .padding(.top, 10)
    }
}
